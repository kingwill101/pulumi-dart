import 'package:pulumi/pulumi.dart' as pulumi;

/// The operating system type required by the containers in the container group.
enum OperatingSystemTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindows("Windows"),
  valueLinux("Linux");

  static OperatingSystemTypes fromValue(String value) => switch (value) {
    "Windows" => .valueWindows,
    "Linux" => .valueLinux,
    _ => throw ArgumentError('Unknown OperatingSystemTypes value: $value'),
  };
}
