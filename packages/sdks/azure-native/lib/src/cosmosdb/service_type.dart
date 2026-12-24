import 'package:pulumi/pulumi.dart' as pulumi;

/// ServiceType for the service.
enum ServiceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSqlDedicatedGateway("SqlDedicatedGateway"),
  valueDataTransfer("DataTransfer"),
  valueGraphAPICompute("GraphAPICompute"),
  valueMaterializedViewsBuilder("MaterializedViewsBuilder");

  static ServiceType fromValue(String value) => switch (value) {
    "SqlDedicatedGateway" => .valueSqlDedicatedGateway,
    "DataTransfer" => .valueDataTransfer,
    "GraphAPICompute" => .valueGraphAPICompute,
    "MaterializedViewsBuilder" => .valueMaterializedViewsBuilder,
    _ => throw ArgumentError('Unknown ServiceType value: $value'),
  };
}
