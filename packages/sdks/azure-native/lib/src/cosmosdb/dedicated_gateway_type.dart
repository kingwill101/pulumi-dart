import 'package:pulumi/pulumi.dart' as pulumi;

/// DedicatedGatewayType for the service.
enum DedicatedGatewayType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIntegratedCache("IntegratedCache"),
  valueDistributedQuery("DistributedQuery");

  static DedicatedGatewayType fromValue(String value) => switch (value) {
    "IntegratedCache" => .valueIntegratedCache,
    "DistributedQuery" => .valueDistributedQuery,
    _ => throw ArgumentError('Unknown DedicatedGatewayType value: $value'),
  };
}
