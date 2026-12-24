import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_transfer_service_resource_properties_response.dart';
import 'graph_apicompute_service_resource_properties_response.dart';
import 'materialized_views_builder_service_resource_properties_response.dart';
import 'sql_dedicated_gateway_service_resource_properties_response.dart';

/// Result data returned by getService.
class const GetServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The unique resource identifier of the database account.
  final String? id,

  /// The name of the database account.
  final String? name,

  /// Services response resource.
  final dynamic properties,

  /// The type of Azure resource.
  final String? type,
}) {
  /// Typed view of [properties].
  GetServiceResultPropertiesUnion? get propertiesValue => pulumi.decodeOptional(
    properties,
    GetServiceResultPropertiesUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'serviceType' wire property.
sealed class GetServiceResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetServiceResultPropertiesUnion item => item,
    DataTransferServiceResourcePropertiesResponse item =>
      GetServiceResultPropertiesUnionAsDataTransferServiceResourcePropertiesResponse(
        item,
      ),
    GraphAPIComputeServiceResourcePropertiesResponse item =>
      GetServiceResultPropertiesUnionAsGraphAPIComputeServiceResourcePropertiesResponse(
        item,
      ),
    MaterializedViewsBuilderServiceResourcePropertiesResponse item =>
      GetServiceResultPropertiesUnionAsMaterializedViewsBuilderServiceResourcePropertiesResponse(
        item,
      ),
    SqlDedicatedGatewayServiceResourcePropertiesResponse item =>
      GetServiceResultPropertiesUnionAsSqlDedicatedGatewayServiceResourcePropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetServiceResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException('Invalid GetServiceResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['serviceType']) {
    'DataTransfer' =>
      GetServiceResultPropertiesUnionAsDataTransferServiceResourcePropertiesResponse(
        DataTransferServiceResourcePropertiesResponse.fromMap(map),
      ),
    'GraphAPICompute' =>
      GetServiceResultPropertiesUnionAsGraphAPIComputeServiceResourcePropertiesResponse(
        GraphAPIComputeServiceResourcePropertiesResponse.fromMap(map),
      ),
    'MaterializedViewsBuilder' =>
      GetServiceResultPropertiesUnionAsMaterializedViewsBuilderServiceResourcePropertiesResponse(
        MaterializedViewsBuilderServiceResourcePropertiesResponse.fromMap(map),
      ),
    'SqlDedicatedGateway' =>
      GetServiceResultPropertiesUnionAsSqlDedicatedGatewayServiceResourcePropertiesResponse(
        SqlDedicatedGatewayServiceResourcePropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetServiceResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetServiceResultPropertiesUnionAsDataTransferServiceResourcePropertiesResponse(
  final DataTransferServiceResourcePropertiesResponse value,
) extends GetServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'serviceType': 'DataTransfer',
    ...value.toMap(),
  };
}

final class const GetServiceResultPropertiesUnionAsGraphAPIComputeServiceResourcePropertiesResponse(
  final GraphAPIComputeServiceResourcePropertiesResponse value,
) extends GetServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'serviceType': 'GraphAPICompute',
    ...value.toMap(),
  };
}

final class const GetServiceResultPropertiesUnionAsMaterializedViewsBuilderServiceResourcePropertiesResponse(
  final MaterializedViewsBuilderServiceResourcePropertiesResponse value,
) extends GetServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'serviceType': 'MaterializedViewsBuilder',
    ...value.toMap(),
  };
}

final class const GetServiceResultPropertiesUnionAsSqlDedicatedGatewayServiceResourcePropertiesResponse(
  final SqlDedicatedGatewayServiceResourcePropertiesResponse value,
) extends GetServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'serviceType': 'SqlDedicatedGateway',
    ...value.toMap(),
  };
}
