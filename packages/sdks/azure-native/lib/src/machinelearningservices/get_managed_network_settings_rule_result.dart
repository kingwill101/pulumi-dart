import 'package:pulumi/pulumi.dart' as pulumi;

import 'fqdn_outbound_rule_response.dart';
import 'private_endpoint_outbound_rule_response.dart';
import 'service_tag_outbound_rule_response.dart';
import 'system_data_response.dart';

/// Result data returned by getManagedNetworkSettingsRule.
class const GetManagedNetworkSettingsRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Outbound Rule for the managed network of a machine learning workspace.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetManagedNetworkSettingsRuleResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetManagedNetworkSettingsRuleResultPropertiesUnion.fromValue,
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
sealed class GetManagedNetworkSettingsRuleResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetManagedNetworkSettingsRuleResultPropertiesUnion item => item,
    FqdnOutboundRuleResponse item =>
      GetManagedNetworkSettingsRuleResultPropertiesUnionAsFqdnOutboundRuleResponse(
        item,
      ),
    PrivateEndpointOutboundRuleResponse item =>
      GetManagedNetworkSettingsRuleResultPropertiesUnionAsPrivateEndpointOutboundRuleResponse(
        item,
      ),
    ServiceTagOutboundRuleResponse item =>
      GetManagedNetworkSettingsRuleResultPropertiesUnionAsServiceTagOutboundRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetManagedNetworkSettingsRuleResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetManagedNetworkSettingsRuleResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'FQDN' =>
      GetManagedNetworkSettingsRuleResultPropertiesUnionAsFqdnOutboundRuleResponse(
        FqdnOutboundRuleResponse.fromMap(map),
      ),
    'PrivateEndpoint' =>
      GetManagedNetworkSettingsRuleResultPropertiesUnionAsPrivateEndpointOutboundRuleResponse(
        PrivateEndpointOutboundRuleResponse.fromMap(map),
      ),
    'ServiceTag' =>
      GetManagedNetworkSettingsRuleResultPropertiesUnionAsServiceTagOutboundRuleResponse(
        ServiceTagOutboundRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetManagedNetworkSettingsRuleResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetManagedNetworkSettingsRuleResultPropertiesUnionAsFqdnOutboundRuleResponse(
  final FqdnOutboundRuleResponse value,
) extends GetManagedNetworkSettingsRuleResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FQDN', ...value.toMap()};
}

final class const GetManagedNetworkSettingsRuleResultPropertiesUnionAsPrivateEndpointOutboundRuleResponse(
  final PrivateEndpointOutboundRuleResponse value,
) extends GetManagedNetworkSettingsRuleResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrivateEndpoint', ...value.toMap()};
}

final class const GetManagedNetworkSettingsRuleResultPropertiesUnionAsServiceTagOutboundRuleResponse(
  final ServiceTagOutboundRuleResponse value,
) extends GetManagedNetworkSettingsRuleResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceTag', ...value.toMap()};
}
