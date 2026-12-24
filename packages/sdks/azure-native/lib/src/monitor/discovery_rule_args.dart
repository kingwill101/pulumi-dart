import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_topology_discovery_rule_properties.dart';
import 'resource_graph_query_discovery_rule_properties.dart';

/// {@template pulumi_monitor_discovery_rule_args_doc}
/// The set of arguments for DiscoveryRule.
/// {@endtemplate}
/// {@macro pulumi_monitor_discovery_rule_args_doc}
class const DiscoveryRuleArgs({
  /// The name of the Azure Monitor Workspace. The name is case insensitive
  required final pulumi.Input<String> azureMonitorWorkspaceName,

  /// Name of the discovery rule. Must be unique within a health model.
  final pulumi.Input<String?>? discoveryRuleName,

  /// Name of health model resource
  required final pulumi.Input<String> healthModelName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<DiscoveryRuleArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<DiscoveryRuleArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : DiscoveryRuleArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceName': azureMonitorWorkspaceName,
      'discoveryRuleName': ?discoveryRuleName,
      'healthModelName': healthModelName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceName: pulumi.decodeInput(
        map['azureMonitorWorkspaceName'],
        pulumi.decodeString,
      ),
      discoveryRuleName: pulumi.decodeOptionalInput(
        map['discoveryRuleName'],
        pulumi.decodeString,
      ),
      healthModelName: pulumi.decodeInput(
        map['healthModelName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'discoveryRuleKind' wire property.
sealed class DiscoveryRuleArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DiscoveryRuleArgsPropertiesUnion item => item,
    ApplicationInsightsTopologyDiscoveryRuleProperties item =>
      DiscoveryRuleArgsPropertiesUnionAsApplicationInsightsTopologyDiscoveryRuleProperties(
        item,
      ),
    ResourceGraphQueryDiscoveryRuleProperties item =>
      DiscoveryRuleArgsPropertiesUnionAsResourceGraphQueryDiscoveryRuleProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DiscoveryRuleArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DiscoveryRuleArgsPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['discoveryRuleKind']) {
    'ApplicationInsightsTopology' =>
      DiscoveryRuleArgsPropertiesUnionAsApplicationInsightsTopologyDiscoveryRuleProperties(
        ApplicationInsightsTopologyDiscoveryRuleProperties.fromMap(map),
      ),
    'ResourceGraphQuery' =>
      DiscoveryRuleArgsPropertiesUnionAsResourceGraphQueryDiscoveryRuleProperties(
        ResourceGraphQueryDiscoveryRuleProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DiscoveryRuleArgsPropertiesUnion discriminator',
    ),
  };
}

final class const DiscoveryRuleArgsPropertiesUnionAsApplicationInsightsTopologyDiscoveryRuleProperties(
  final ApplicationInsightsTopologyDiscoveryRuleProperties value,
) extends DiscoveryRuleArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discoveryRuleKind': 'ApplicationInsightsTopology',
    ...value.toMap(),
  };
}

final class const DiscoveryRuleArgsPropertiesUnionAsResourceGraphQueryDiscoveryRuleProperties(
  final ResourceGraphQueryDiscoveryRuleProperties value,
) extends DiscoveryRuleArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discoveryRuleKind': 'ResourceGraphQuery',
    ...value.toMap(),
  };
}
