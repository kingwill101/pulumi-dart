import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode the network plugin should use.
enum NetworkPluginMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOverlay("overlay");

  static NetworkPluginMode fromValue(String value) => switch (value) {
    "overlay" => .valueOverlay,
    _ => throw ArgumentError('Unknown NetworkPluginMode value: $value'),
  };
}
