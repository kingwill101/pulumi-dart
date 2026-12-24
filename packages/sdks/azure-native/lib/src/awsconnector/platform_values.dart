import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum PlatformValues(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  windows("Windows");

  static PlatformValues fromValue(String value) => switch (value) {
    "Windows" => .windows,
    _ => throw ArgumentError('Unknown PlatformValues value: $value'),
  };
}
