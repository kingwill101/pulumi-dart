import 'package:pulumi/pulumi.dart' as pulumi;

/// The operating system type of the cloud shell. Deprecated, use preferredShellType.
enum OsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindows("Windows"),
  valueLinux("Linux");

  static OsType fromValue(String value) => switch (value) {
    "Windows" => .valueWindows,
    "Linux" => .valueLinux,
    _ => throw ArgumentError('Unknown OsType value: $value'),
  };
}
