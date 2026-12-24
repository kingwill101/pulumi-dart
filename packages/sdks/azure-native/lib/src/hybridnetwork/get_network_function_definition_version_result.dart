import 'package:pulumi/pulumi.dart' as pulumi;

import 'containerized_network_function_definition_version_response.dart';
import 'system_data_response.dart';
import 'virtual_network_function_network_function_definition_version_response.dart';

/// Result data returned by getNetworkFunctionDefinitionVersion.
class const GetNetworkFunctionDefinitionVersionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Network function definition version properties.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetNetworkFunctionDefinitionVersionResultPropertiesUnion?
  get propertiesValue => pulumi.decodeOptional(
    properties,
    GetNetworkFunctionDefinitionVersionResultPropertiesUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'networkFunctionType' wire property.
sealed class GetNetworkFunctionDefinitionVersionResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetNetworkFunctionDefinitionVersionResultPropertiesUnion item => item,
    ContainerizedNetworkFunctionDefinitionVersionResponse item =>
      GetNetworkFunctionDefinitionVersionResultPropertiesUnionAsContainerizedNetworkFunctionDefinitionVersionResponse(
        item,
      ),
    VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponse item =>
      GetNetworkFunctionDefinitionVersionResultPropertiesUnionAsVirtualNetworkFunctionNetworkFunctionDefinitionVersionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetNetworkFunctionDefinitionVersionResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetNetworkFunctionDefinitionVersionResultPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['networkFunctionType']) {
    'ContainerizedNetworkFunction' =>
      GetNetworkFunctionDefinitionVersionResultPropertiesUnionAsContainerizedNetworkFunctionDefinitionVersionResponse(
        ContainerizedNetworkFunctionDefinitionVersionResponse.fromMap(map),
      ),
    'VirtualNetworkFunction' =>
      GetNetworkFunctionDefinitionVersionResultPropertiesUnionAsVirtualNetworkFunctionNetworkFunctionDefinitionVersionResponse(
        VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown GetNetworkFunctionDefinitionVersionResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetNetworkFunctionDefinitionVersionResultPropertiesUnionAsContainerizedNetworkFunctionDefinitionVersionResponse(
  final ContainerizedNetworkFunctionDefinitionVersionResponse value,
) extends GetNetworkFunctionDefinitionVersionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'networkFunctionType': 'ContainerizedNetworkFunction',
    ...value.toMap(),
  };
}

final class const GetNetworkFunctionDefinitionVersionResultPropertiesUnionAsVirtualNetworkFunctionNetworkFunctionDefinitionVersionResponse(
  final VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponse value,
) extends GetNetworkFunctionDefinitionVersionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'networkFunctionType': 'VirtualNetworkFunction',
    ...value.toMap(),
  };
}
