import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the azure SQL compute tier.
enum ComputeTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  automatic("Automatic"),
  provisioned("Provisioned"),
  serverless("Serverless");

  static ComputeTier fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Automatic" => .automatic,
    "Provisioned" => .provisioned,
    "Serverless" => .serverless,
    _ => throw ArgumentError('Unknown ComputeTier value: $value'),
  };
}
