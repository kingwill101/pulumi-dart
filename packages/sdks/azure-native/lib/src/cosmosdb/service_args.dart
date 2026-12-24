import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_transfer_service_resource_create_update_properties.dart';
import 'graph_apicompute_service_resource_create_update_properties.dart';
import 'materialized_views_builder_service_resource_create_update_properties.dart';
import 'sql_dedicated_gateway_service_resource_create_update_properties.dart';

/// {@template pulumi_cosmosdb_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_service_args_doc}
class const ServiceArgs({
  /// Cosmos DB database account name.
  required final pulumi.Input<String> accountName,

  /// Properties in ServiceResourceCreateUpdateParameters.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Cosmos DB service name.
  final pulumi.Input<String?>? serviceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ServiceArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<ServiceArgsPropertiesUnion?>(
          input,
          (value) => value == null
              ? null
              : ServiceArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'serviceName': ?serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'serviceType' wire property.
sealed class ServiceArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ServiceArgsPropertiesUnion item => item,
    DataTransferServiceResourceCreateUpdateProperties item =>
      ServiceArgsPropertiesUnionAsDataTransferServiceResourceCreateUpdateProperties(
        item,
      ),
    GraphAPIComputeServiceResourceCreateUpdateProperties item =>
      ServiceArgsPropertiesUnionAsGraphAPIComputeServiceResourceCreateUpdateProperties(
        item,
      ),
    MaterializedViewsBuilderServiceResourceCreateUpdateProperties item =>
      ServiceArgsPropertiesUnionAsMaterializedViewsBuilderServiceResourceCreateUpdateProperties(
        item,
      ),
    SqlDedicatedGatewayServiceResourceCreateUpdateProperties item =>
      ServiceArgsPropertiesUnionAsSqlDedicatedGatewayServiceResourceCreateUpdateProperties(
        item,
      ),
    Map map => pulumi.decodeObject(map, ServiceArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid ServiceArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['serviceType']) {
    'DataTransfer' =>
      ServiceArgsPropertiesUnionAsDataTransferServiceResourceCreateUpdateProperties(
        DataTransferServiceResourceCreateUpdateProperties.fromMap(map),
      ),
    'GraphAPICompute' =>
      ServiceArgsPropertiesUnionAsGraphAPIComputeServiceResourceCreateUpdateProperties(
        GraphAPIComputeServiceResourceCreateUpdateProperties.fromMap(map),
      ),
    'MaterializedViewsBuilder' =>
      ServiceArgsPropertiesUnionAsMaterializedViewsBuilderServiceResourceCreateUpdateProperties(
        MaterializedViewsBuilderServiceResourceCreateUpdateProperties.fromMap(
          map,
        ),
      ),
    'SqlDedicatedGateway' =>
      ServiceArgsPropertiesUnionAsSqlDedicatedGatewayServiceResourceCreateUpdateProperties(
        SqlDedicatedGatewayServiceResourceCreateUpdateProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ServiceArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ServiceArgsPropertiesUnionAsDataTransferServiceResourceCreateUpdateProperties(
  final DataTransferServiceResourceCreateUpdateProperties value,
) extends ServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'serviceType': 'DataTransfer',
    ...value.toMap(),
  };
}

final class const ServiceArgsPropertiesUnionAsGraphAPIComputeServiceResourceCreateUpdateProperties(
  final GraphAPIComputeServiceResourceCreateUpdateProperties value,
) extends ServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'serviceType': 'GraphAPICompute',
    ...value.toMap(),
  };
}

final class const ServiceArgsPropertiesUnionAsMaterializedViewsBuilderServiceResourceCreateUpdateProperties(
  final MaterializedViewsBuilderServiceResourceCreateUpdateProperties value,
) extends ServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'serviceType': 'MaterializedViewsBuilder',
    ...value.toMap(),
  };
}

final class const ServiceArgsPropertiesUnionAsSqlDedicatedGatewayServiceResourceCreateUpdateProperties(
  final SqlDedicatedGatewayServiceResourceCreateUpdateProperties value,
) extends ServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'serviceType': 'SqlDedicatedGateway',
    ...value.toMap(),
  };
}
