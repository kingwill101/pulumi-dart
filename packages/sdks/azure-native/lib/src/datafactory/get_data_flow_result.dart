import 'package:pulumi/pulumi.dart' as pulumi;

import 'flowlet_response.dart';
import 'mapping_data_flow_response.dart';
import 'system_data_response.dart';
import 'wrangling_data_flow_response.dart';

/// Result data returned by getDataFlow.
class const GetDataFlowResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// "If etag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.")
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Data flow properties.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetDataFlowResultPropertiesUnion? get propertiesValue => pulumi
      .decodeOptional(properties, GetDataFlowResultPropertiesUnion.fromValue);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetDataFlowResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetDataFlowResultPropertiesUnion item => item,
    FlowletResponse item => GetDataFlowResultPropertiesUnionAsFlowletResponse(
      item,
    ),
    MappingDataFlowResponse item =>
      GetDataFlowResultPropertiesUnionAsMappingDataFlowResponse(item),
    WranglingDataFlowResponse item =>
      GetDataFlowResultPropertiesUnionAsWranglingDataFlowResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetDataFlowResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetDataFlowResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Flowlet' => GetDataFlowResultPropertiesUnionAsFlowletResponse(
      FlowletResponse.fromMap(map),
    ),
    'MappingDataFlow' =>
      GetDataFlowResultPropertiesUnionAsMappingDataFlowResponse(
        MappingDataFlowResponse.fromMap(map),
      ),
    'WranglingDataFlow' =>
      GetDataFlowResultPropertiesUnionAsWranglingDataFlowResponse(
        WranglingDataFlowResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetDataFlowResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetDataFlowResultPropertiesUnionAsFlowletResponse(
  final FlowletResponse value,
) extends GetDataFlowResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Flowlet', ...value.toMap()};
}

final class const GetDataFlowResultPropertiesUnionAsMappingDataFlowResponse(
  final MappingDataFlowResponse value,
) extends GetDataFlowResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MappingDataFlow', ...value.toMap()};
}

final class const GetDataFlowResultPropertiesUnionAsWranglingDataFlowResponse(
  final WranglingDataFlowResponse value,
) extends GetDataFlowResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'WranglingDataFlow',
    ...value.toMap(),
  };
}
