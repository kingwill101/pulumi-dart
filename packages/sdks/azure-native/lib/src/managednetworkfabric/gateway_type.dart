import 'package:pulumi/pulumi.dart' as pulumi;

/// Gateway Type of the resource.
enum GatewayType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInfrastructure("Infrastructure"),
  valueWorkload("Workload");

  static GatewayType fromValue(String value) => switch (value) {
    "Infrastructure" => .valueInfrastructure,
    "Workload" => .valueWorkload,
    _ => throw ArgumentError('Unknown GatewayType value: $value'),
  };
}
