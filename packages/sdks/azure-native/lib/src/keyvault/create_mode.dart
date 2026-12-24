import 'package:pulumi/pulumi.dart' as pulumi;

/// The vault's create mode to indicate whether the vault need to be recovered or not.
enum CreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRecover("recover"),
  valueDefault("default");

  static CreateMode fromValue(String value) => switch (value) {
    "recover" => .valueRecover,
    "default" => .valueDefault,
    _ => throw ArgumentError('Unknown CreateMode value: $value'),
  };
}
