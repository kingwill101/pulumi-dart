import 'package:pulumi/pulumi.dart' as pulumi;

/// The operating system type. The default is Linux.
enum OSType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLinux("Linux"),
  valueWindows("Windows");

  static OSType fromValue(String value) => switch (value) {
    "Linux" => .valueLinux,
    "Windows" => .valueWindows,
    _ => throw ArgumentError('Unknown OSType value: $value'),
  };
}
