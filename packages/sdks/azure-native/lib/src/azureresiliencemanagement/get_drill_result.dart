import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'regional_drill_properties_response.dart';
import 'system_data_response.dart';
import 'zonal_drill_properties_response.dart';

/// Result data returned by getDrill.
class const GetDrillResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity,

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
  GetDrillResultPropertiesUnion? get propertiesValue => pulumi.decodeOptional(
    properties,
    GetDrillResultPropertiesUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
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
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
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

/// Typed variants selected by the 'drillType' wire property.
sealed class GetDrillResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetDrillResultPropertiesUnion item => item,
    RegionalDrillPropertiesResponse item =>
      GetDrillResultPropertiesUnionAsRegionalDrillPropertiesResponse(item),
    ZonalDrillPropertiesResponse item =>
      GetDrillResultPropertiesUnionAsZonalDrillPropertiesResponse(item),
    Map map => pulumi.decodeObject(map, GetDrillResultPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid GetDrillResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['drillType']) {
    'Regional' =>
      GetDrillResultPropertiesUnionAsRegionalDrillPropertiesResponse(
        RegionalDrillPropertiesResponse.fromMap(map),
      ),
    'Zonal' => GetDrillResultPropertiesUnionAsZonalDrillPropertiesResponse(
      ZonalDrillPropertiesResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetDrillResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetDrillResultPropertiesUnionAsRegionalDrillPropertiesResponse(
  final RegionalDrillPropertiesResponse value,
) extends GetDrillResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'drillType': 'Regional', ...value.toMap()};
}

final class const GetDrillResultPropertiesUnionAsZonalDrillPropertiesResponse(
  final ZonalDrillPropertiesResponse value,
) extends GetDrillResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'drillType': 'Zonal', ...value.toMap()};
}
