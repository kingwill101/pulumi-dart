import 'package:pulumi/pulumi.dart' as pulumi;

/// The workspace compute mode. Required on create, cannot be changed. Possible values include: 'Serverless', 'Hybrid'
enum ComputeMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serverless("Serverless"),
  hybrid("Hybrid");

  static ComputeMode fromValue(String value) => switch (value) {
    "Serverless" => .serverless,
    "Hybrid" => .hybrid,
    _ => throw ArgumentError('Unknown ComputeMode value: $value'),
  };
}
