import 'package:pulumi/pulumi.dart' as pulumi;

enum NetworkMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("default"),
  valueHost("host"),
  valueNone("none");

  static NetworkMode fromValue(String value) => switch (value) {
    "default" => .valueDefault,
    "host" => .valueHost,
    "none" => .valueNone,
    _ => throw ArgumentError('Unknown NetworkMode value: $value'),
  };
}
