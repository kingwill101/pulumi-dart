import 'package:pulumi/pulumi.dart' as pulumi;

enum EngineMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  provisioned("provisioned"),
  serverless("serverless"),
  parallelQuery("parallelquery"),
  global("global");

  static EngineMode fromValue(String value) => switch (value) {
    "provisioned" => .provisioned,
    "serverless" => .serverless,
    "parallelquery" => .parallelQuery,
    "global" => .global,
    _ => throw ArgumentError('Unknown EngineMode value: $value'),
  };
}
