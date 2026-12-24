import 'package:pulumi/pulumi.dart' as pulumi;

/// The OS type.
enum OperatingSystemTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueWindows("Windows"),
  valueLinux("Linux");

  static OperatingSystemTypes fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Windows" => .valueWindows,
    "Linux" => .valueLinux,
    _ => throw ArgumentError('Unknown OperatingSystemTypes value: $value'),
  };
}
