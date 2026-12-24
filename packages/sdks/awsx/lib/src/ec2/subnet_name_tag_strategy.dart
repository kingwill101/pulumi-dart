import 'package:pulumi/pulumi.dart' as pulumi;

/// Strategy for the AWS `Name` tag applied to the subnets generated for each availability zone. Does not affect Pulumi logical resource names or URNs.
enum SubnetNameTagStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLegacy("Legacy"),
  valueAvailabilityZone("AvailabilityZone");

  static SubnetNameTagStrategy fromValue(String value) => switch (value) {
    "Legacy" => .valueLegacy,
    "AvailabilityZone" => .valueAvailabilityZone,
    _ => throw ArgumentError('Unknown SubnetNameTagStrategy value: $value'),
  };
}
