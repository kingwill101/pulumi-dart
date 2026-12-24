import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of operating system.
enum OSType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindows("Windows"),
  valueLinux("Linux");

  static OSType fromValue(String value) => switch (value) {
    "Windows" => .valueWindows,
    "Linux" => .valueLinux,
    _ => throw ArgumentError('Unknown OSType value: $value'),
  };
}
