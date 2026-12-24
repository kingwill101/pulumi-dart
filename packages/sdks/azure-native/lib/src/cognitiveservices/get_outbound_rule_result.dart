import 'package:pulumi/pulumi.dart' as pulumi;

import 'fqdn_outbound_rule_response.dart';
import 'private_endpoint_outbound_rule_response.dart';
import 'service_tag_outbound_rule_response.dart';
import 'system_data_response.dart';

/// Result data returned by getOutboundRule.
class const GetOutboundRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Outbound Rule for the managed network of a cognitive services account.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetOutboundRuleResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetOutboundRuleResultPropertiesUnion.fromValue,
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
sealed class GetOutboundRuleResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetOutboundRuleResultPropertiesUnion item => item,
    FqdnOutboundRuleResponse item =>
      GetOutboundRuleResultPropertiesUnionAsFqdnOutboundRuleResponse(item),
    PrivateEndpointOutboundRuleResponse item =>
      GetOutboundRuleResultPropertiesUnionAsPrivateEndpointOutboundRuleResponse(
        item,
      ),
    ServiceTagOutboundRuleResponse item =>
      GetOutboundRuleResultPropertiesUnionAsServiceTagOutboundRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetOutboundRuleResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetOutboundRuleResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'FQDN' => GetOutboundRuleResultPropertiesUnionAsFqdnOutboundRuleResponse(
      FqdnOutboundRuleResponse.fromMap(map),
    ),
    'PrivateEndpoint' =>
      GetOutboundRuleResultPropertiesUnionAsPrivateEndpointOutboundRuleResponse(
        PrivateEndpointOutboundRuleResponse.fromMap(map),
      ),
    'ServiceTag' =>
      GetOutboundRuleResultPropertiesUnionAsServiceTagOutboundRuleResponse(
        ServiceTagOutboundRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetOutboundRuleResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetOutboundRuleResultPropertiesUnionAsFqdnOutboundRuleResponse(
  final FqdnOutboundRuleResponse value,
) extends GetOutboundRuleResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FQDN', ...value.toMap()};
}

final class const GetOutboundRuleResultPropertiesUnionAsPrivateEndpointOutboundRuleResponse(
  final PrivateEndpointOutboundRuleResponse value,
) extends GetOutboundRuleResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrivateEndpoint', ...value.toMap()};
}

final class const GetOutboundRuleResultPropertiesUnionAsServiceTagOutboundRuleResponse(
  final ServiceTagOutboundRuleResponse value,
) extends GetOutboundRuleResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceTag', ...value.toMap()};
}
