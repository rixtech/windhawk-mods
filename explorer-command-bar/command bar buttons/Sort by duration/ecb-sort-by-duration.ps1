# For use with Explorer Command Bar Windhawk mod (https://windhawk.net/mods/explorer-command-bar)
#
# Sorts the active File Explorer view by music duration (track length), toggling direction.
# In Open-Shell Classic Explorer Bar this is `sortby {64440490-4C8B-11D1-8B70-080036B11A03}, 3`
#
# Type: Single button
# Name: Sort by duration
# Command: powershell.exe
# Parameters: -STA -ExecutionPolicy Bypass -NoProfile -File "C:\belfry\windhawk\ecb-sort-by-duration.ps1"
# Window style: Hidden
# Icon: C:\icons\windows.copyto.ico

$interopSource = @'
using System;
using System.Runtime.InteropServices;

public static class ExplorerSortInterop
{
    private static readonly Guid ServiceTopLevelBrowser =
        new Guid("4C96BE40-915C-11CF-99D3-00AA004AE837");
    private static readonly Guid IidShellBrowser =
        new Guid("000214E2-0000-0000-C000-000000000046");
    private static readonly Guid IidFolderView2 =
        new Guid("1AF3A467-214F-4298-908E-06B03E0B39F9");
    private static readonly Guid IidServiceProvider =
        new Guid("6D5140C1-7436-11CE-8034-00AA006009FA");

    private const int SortAscending = 1;
    private const int SortDescending = -1;

    [StructLayout(LayoutKind.Sequential)]
    private struct PropertyKey
    {
        public Guid FormatId;
        public uint PropertyId;
    }

    [StructLayout(LayoutKind.Sequential)]
    private struct SortColumn
    {
        public PropertyKey PropertyKey;
        public int Direction;
    }

    [UnmanagedFunctionPointer(CallingConvention.StdCall)]
    private delegate int QueryServiceDelegate(
        IntPtr thisPtr,
        ref Guid service,
        ref Guid iid,
        out IntPtr result);

    [UnmanagedFunctionPointer(CallingConvention.StdCall)]
    private delegate int QueryActiveShellViewDelegate(
        IntPtr thisPtr,
        out IntPtr shellView);

    [UnmanagedFunctionPointer(CallingConvention.StdCall)]
    private delegate int SetSortColumnsDelegate(
        IntPtr thisPtr,
        ref SortColumn columns,
        int columnCount);

    [UnmanagedFunctionPointer(CallingConvention.StdCall)]
    private delegate int GetSortColumnCountDelegate(
        IntPtr thisPtr,
        out int columnCount);

    [UnmanagedFunctionPointer(CallingConvention.StdCall)]
    private delegate int GetSortColumnsDelegate(
        IntPtr thisPtr,
        IntPtr columns,
        int columnCount);

    [DllImport("user32.dll")]
    private static extern IntPtr GetForegroundWindow();

    public static long GetForegroundWindowHandle()
    {
        return GetForegroundWindow().ToInt64();
    }

    public static void SortByDuration(object explorerWindow)
    {
        IntPtr unknown = IntPtr.Zero;
        IntPtr serviceProvider = IntPtr.Zero;
        IntPtr shellBrowser = IntPtr.Zero;
        IntPtr shellView = IntPtr.Zero;
        IntPtr folderView2 = IntPtr.Zero;

        try
        {
            unknown = Marshal.GetIUnknownForObject(explorerWindow);
            serviceProvider = QueryInterface(unknown, IidServiceProvider);

            IntPtr serviceVtable = Marshal.ReadIntPtr(serviceProvider);
            IntPtr queryServicePointer =
                Marshal.ReadIntPtr(serviceVtable, 3 * IntPtr.Size);
            QueryServiceDelegate queryService =
                (QueryServiceDelegate)Marshal.GetDelegateForFunctionPointer(
                    queryServicePointer, typeof(QueryServiceDelegate));

            Guid service = ServiceTopLevelBrowser;
            Guid browserIid = IidShellBrowser;
            ThrowIfFailed(queryService(
                serviceProvider, ref service, ref browserIid, out shellBrowser));

            IntPtr browserVtable = Marshal.ReadIntPtr(shellBrowser);
            IntPtr queryViewPointer =
                Marshal.ReadIntPtr(browserVtable, 15 * IntPtr.Size);
            QueryActiveShellViewDelegate queryView =
                (QueryActiveShellViewDelegate)Marshal.GetDelegateForFunctionPointer(
                    queryViewPointer, typeof(QueryActiveShellViewDelegate));
            ThrowIfFailed(queryView(shellBrowser, out shellView));

            folderView2 = QueryInterface(shellView, IidFolderView2);

            IntPtr viewVtable = Marshal.ReadIntPtr(folderView2);
            IntPtr getSortColumnCountPointer =
                Marshal.ReadIntPtr(viewVtable, 26 * IntPtr.Size);
            GetSortColumnCountDelegate getSortColumnCount =
                (GetSortColumnCountDelegate)Marshal.GetDelegateForFunctionPointer(
                    getSortColumnCountPointer, typeof(GetSortColumnCountDelegate));
            int currentColumnCount;
            ThrowIfFailed(getSortColumnCount(folderView2, out currentColumnCount));

            int direction = SortAscending;
            if (currentColumnCount > 0)
            {
                int columnSize = Marshal.SizeOf(typeof(SortColumn));
                IntPtr currentColumns = Marshal.AllocCoTaskMem(columnSize * currentColumnCount);
                try
                {
                    IntPtr getSortColumnsPointer =
                        Marshal.ReadIntPtr(viewVtable, 28 * IntPtr.Size);
                    GetSortColumnsDelegate getSortColumns =
                        (GetSortColumnsDelegate)Marshal.GetDelegateForFunctionPointer(
                            getSortColumnsPointer, typeof(GetSortColumnsDelegate));
                    ThrowIfFailed(getSortColumns(
                        folderView2, currentColumns, currentColumnCount));

                    for (int i = 0; i < currentColumnCount; i++)
                    {
                        IntPtr columnPointer = IntPtr.Add(currentColumns, i * columnSize);
                        SortColumn currentColumn =
                            (SortColumn)Marshal.PtrToStructure(
                                columnPointer, typeof(SortColumn));
                        if (currentColumn.PropertyKey.FormatId ==
                                new Guid("64440490-4C8B-11D1-8B70-080036B11A03") &&
                            currentColumn.PropertyKey.PropertyId == 3)
                        {
                            direction = currentColumn.Direction == SortAscending
                                ? SortDescending
                                : SortAscending;
                            break;
                        }
                    }
                }
                finally
                {
                    Marshal.FreeCoTaskMem(currentColumns);
                }
            }

            IntPtr setSortColumnsPointer =
                Marshal.ReadIntPtr(viewVtable, 27 * IntPtr.Size);
            SetSortColumnsDelegate setSortColumns =
                (SetSortColumnsDelegate)Marshal.GetDelegateForFunctionPointer(
                    setSortColumnsPointer, typeof(SetSortColumnsDelegate));

            SortColumn column = new SortColumn
            {
                PropertyKey = new PropertyKey
                {
                    FormatId = new Guid("64440490-4C8B-11D1-8B70-080036B11A03"),
                    PropertyId = 3
                },
                Direction = direction
            };

            ThrowIfFailed(setSortColumns(folderView2, ref column, 1));
        }
        finally
        {
            Release(folderView2);
            Release(shellView);
            Release(shellBrowser);
            Release(serviceProvider);
            Release(unknown);
        }
    }

    private static IntPtr QueryInterface(IntPtr unknown, Guid iid)
    {
        IntPtr result;
        Marshal.ThrowExceptionForHR(Marshal.QueryInterface(unknown, ref iid, out result));
        return result;
    }

    private static void ThrowIfFailed(int hresult)
    {
        Marshal.ThrowExceptionForHR(hresult);
    }

    private static void Release(IntPtr pointer)
    {
        if (pointer != IntPtr.Zero)
        {
            Marshal.Release(pointer);
        }
    }
}
'@

Add-Type -TypeDefinition $interopSource -ErrorAction Stop

$foregroundWindow = [ExplorerSortInterop]::GetForegroundWindowHandle()
$shell = New-Object -ComObject Shell.Application
$explorerWindow = $null

foreach ($window in $shell.Windows()) {
    if ([long]$window.HWND -eq $foregroundWindow) {
        $explorerWindow = $window
        break
    }
}

if ($null -eq $explorerWindow) {
    throw 'No foreground File Explorer window was found. Click in the target Explorer window and try again.'
}

[ExplorerSortInterop]::SortByDuration($explorerWindow)
