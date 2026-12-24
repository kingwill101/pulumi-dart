import 'package:pulumi/pulumi.dart' as pulumi;

/// The tracing mode.
enum TracingConfigMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("Active"),
  passThrough("PassThrough");

  static TracingConfigMode fromValue(String value) => switch (value) {
    "Active" => .active,
    "PassThrough" => .passThrough,
    _ => throw ArgumentError('Unknown TracingConfigMode value: $value'),
  };
}
