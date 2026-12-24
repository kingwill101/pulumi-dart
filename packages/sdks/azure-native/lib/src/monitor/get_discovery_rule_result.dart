import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_topology_discovery_rule_properties_response.dart';
import 'resource_graph_query_discovery_rule_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDiscoveryRule.
class const GetDiscoveryRuleResult({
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
  GetDiscoveryRuleResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetDiscoveryRuleResultPropertiesUnion.fromValue,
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

/// Typed variants selected by the 'discoveryRuleKind' wire property.
sealed class GetDiscoveryRuleResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetDiscoveryRuleResultPropertiesUnion item => item,
    ApplicationInsightsTopologyDiscoveryRulePropertiesResponse item =>
      GetDiscoveryRuleResultPropertiesUnionAsApplicationInsightsTopologyDiscoveryRulePropertiesResponse(
        item,
      ),
    ResourceGraphQueryDiscoveryRulePropertiesResponse item =>
      GetDiscoveryRuleResultPropertiesUnionAsResourceGraphQueryDiscoveryRulePropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetDiscoveryRuleResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetDiscoveryRuleResultPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['discoveryRuleKind']) {
    'ApplicationInsightsTopology' =>
      GetDiscoveryRuleResultPropertiesUnionAsApplicationInsightsTopologyDiscoveryRulePropertiesResponse(
        ApplicationInsightsTopologyDiscoveryRulePropertiesResponse.fromMap(map),
      ),
    'ResourceGraphQuery' =>
      GetDiscoveryRuleResultPropertiesUnionAsResourceGraphQueryDiscoveryRulePropertiesResponse(
        ResourceGraphQueryDiscoveryRulePropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetDiscoveryRuleResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetDiscoveryRuleResultPropertiesUnionAsApplicationInsightsTopologyDiscoveryRulePropertiesResponse(
  final ApplicationInsightsTopologyDiscoveryRulePropertiesResponse value,
) extends GetDiscoveryRuleResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discoveryRuleKind': 'ApplicationInsightsTopology',
    ...value.toMap(),
  };
}

final class const GetDiscoveryRuleResultPropertiesUnionAsResourceGraphQueryDiscoveryRulePropertiesResponse(
  final ResourceGraphQueryDiscoveryRulePropertiesResponse value,
) extends GetDiscoveryRuleResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discoveryRuleKind': 'ResourceGraphQuery',
    ...value.toMap(),
  };
}
