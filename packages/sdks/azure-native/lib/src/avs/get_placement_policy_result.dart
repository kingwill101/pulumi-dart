import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'vm_host_placement_policy_properties_response.dart';
import 'vm_vm_placement_policy_properties_response.dart';

/// Result data returned by getPlacementPolicy.
class const GetPlacementPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The resource-specific properties for this resource.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetPlacementPolicyResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetPlacementPolicyResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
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
sealed class GetPlacementPolicyResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetPlacementPolicyResultPropertiesUnion item => item,
    VmHostPlacementPolicyPropertiesResponse item =>
      GetPlacementPolicyResultPropertiesUnionAsVmHostPlacementPolicyPropertiesResponse(
        item,
      ),
    VmVmPlacementPolicyPropertiesResponse item =>
      GetPlacementPolicyResultPropertiesUnionAsVmVmPlacementPolicyPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetPlacementPolicyResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetPlacementPolicyResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'VmHost' =>
      GetPlacementPolicyResultPropertiesUnionAsVmHostPlacementPolicyPropertiesResponse(
        VmHostPlacementPolicyPropertiesResponse.fromMap(map),
      ),
    'VmVm' =>
      GetPlacementPolicyResultPropertiesUnionAsVmVmPlacementPolicyPropertiesResponse(
        VmVmPlacementPolicyPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetPlacementPolicyResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetPlacementPolicyResultPropertiesUnionAsVmHostPlacementPolicyPropertiesResponse(
  final VmHostPlacementPolicyPropertiesResponse value,
) extends GetPlacementPolicyResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VmHost', ...value.toMap()};
}

final class const GetPlacementPolicyResultPropertiesUnionAsVmVmPlacementPolicyPropertiesResponse(
  final VmVmPlacementPolicyPropertiesResponse value,
) extends GetPlacementPolicyResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VmVm', ...value.toMap()};
}
