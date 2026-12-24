import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to install GPU drivers. When it's not specified, default is Install.
enum GPUDriver(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInstall("Install"),
  valueNone("None");

  static GPUDriver fromValue(String value) => switch (value) {
    "Install" => .valueInstall,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown GPUDriver value: $value'),
  };
}
