import 'package:pulumi/pulumi.dart' as pulumi;

enum OperatingSystemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindows("Windows"),
  valueLinux("Linux");

  static OperatingSystemType fromValue(String value) => switch (value) {
    "Windows" => .valueWindows,
    "Linux" => .valueLinux,
    _ => throw ArgumentError('Unknown OperatingSystemType value: $value'),
  };
}
