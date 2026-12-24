import 'package:pulumi/pulumi.dart' as pulumi;

/// The operation system required by the code in service.
enum OperatingSystemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLinux("Linux"),
  valueWindows("Windows");

  static OperatingSystemType fromValue(String value) => switch (value) {
    "Linux" => .valueLinux,
    "Windows" => .valueWindows,
    _ => throw ArgumentError('Unknown OperatingSystemType value: $value'),
  };
}
