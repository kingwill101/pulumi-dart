import 'package:pulumi/pulumi.dart' as pulumi;

enum CacheMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMin("min"),
  valueMax("max");

  static CacheMode fromValue(String value) => switch (value) {
    "min" => .valueMin,
    "max" => .valueMax,
    _ => throw ArgumentError('Unknown CacheMode value: $value'),
  };
}
