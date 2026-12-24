import 'package:pulumi/pulumi.dart' as pulumi;

import 'addon_arc_properties_response.dart';
import 'addon_hcx_properties_response.dart';
import 'addon_srm_properties_response.dart';
import 'addon_vr_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAddon.
class const GetAddonResult({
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
  GetAddonResultPropertiesUnion? get propertiesValue => pulumi.decodeOptional(
    properties,
    GetAddonResultPropertiesUnion.fromValue,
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

/// Typed variants selected by the 'addonType' wire property.
sealed class GetAddonResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetAddonResultPropertiesUnion item => item,
    AddonArcPropertiesResponse item =>
      GetAddonResultPropertiesUnionAsAddonArcPropertiesResponse(item),
    AddonHcxPropertiesResponse item =>
      GetAddonResultPropertiesUnionAsAddonHcxPropertiesResponse(item),
    AddonSrmPropertiesResponse item =>
      GetAddonResultPropertiesUnionAsAddonSrmPropertiesResponse(item),
    AddonVrPropertiesResponse item =>
      GetAddonResultPropertiesUnionAsAddonVrPropertiesResponse(item),
    Map map => pulumi.decodeObject(map, GetAddonResultPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid GetAddonResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['addonType']) {
    'Arc' => GetAddonResultPropertiesUnionAsAddonArcPropertiesResponse(
      AddonArcPropertiesResponse.fromMap(map),
    ),
    'HCX' => GetAddonResultPropertiesUnionAsAddonHcxPropertiesResponse(
      AddonHcxPropertiesResponse.fromMap(map),
    ),
    'SRM' => GetAddonResultPropertiesUnionAsAddonSrmPropertiesResponse(
      AddonSrmPropertiesResponse.fromMap(map),
    ),
    'VR' => GetAddonResultPropertiesUnionAsAddonVrPropertiesResponse(
      AddonVrPropertiesResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetAddonResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetAddonResultPropertiesUnionAsAddonArcPropertiesResponse(
  final AddonArcPropertiesResponse value,
) extends GetAddonResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'addonType': 'Arc', ...value.toMap()};
}

final class const GetAddonResultPropertiesUnionAsAddonHcxPropertiesResponse(
  final AddonHcxPropertiesResponse value,
) extends GetAddonResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'addonType': 'HCX', ...value.toMap()};
}

final class const GetAddonResultPropertiesUnionAsAddonSrmPropertiesResponse(
  final AddonSrmPropertiesResponse value,
) extends GetAddonResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'addonType': 'SRM', ...value.toMap()};
}

final class const GetAddonResultPropertiesUnionAsAddonVrPropertiesResponse(
  final AddonVrPropertiesResponse value,
) extends GetAddonResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'addonType': 'VR', ...value.toMap()};
}
