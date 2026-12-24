import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of OS for which the key is requested.
enum OsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindows7("Windows7"),
  valueWindowsServer2008("WindowsServer2008"),
  valueWindowsServer2008R2("WindowsServer2008R2");

  static OsType fromValue(String value) => switch (value) {
    "Windows7" => .valueWindows7,
    "WindowsServer2008" => .valueWindowsServer2008,
    "WindowsServer2008R2" => .valueWindowsServer2008R2,
    _ => throw ArgumentError('Unknown OsType value: $value'),
  };
}
