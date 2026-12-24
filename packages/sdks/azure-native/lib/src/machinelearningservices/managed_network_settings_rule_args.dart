import 'package:pulumi/pulumi.dart' as pulumi;

import 'fqdn_outbound_rule.dart';
import 'private_endpoint_outbound_rule.dart';
import 'service_tag_outbound_rule.dart';

/// {@template pulumi_machinelearningservices_managed_network_settings_rule_args_doc}
/// The set of arguments for ManagedNetworkSettingsRule.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_managed_network_settings_rule_args_doc}
class const ManagedNetworkSettingsRuleArgs({
  /// Outbound Rule for the managed network of a machine learning workspace.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the workspace managed network outbound rule
  final pulumi.Input<String?>? ruleName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ManagedNetworkSettingsRuleArgsPropertiesUnion>
  get propertiesValue =>
      pulumi.decodeUnionInput<ManagedNetworkSettingsRuleArgsPropertiesUnion>(
        properties,
        ManagedNetworkSettingsRuleArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'ruleName': ?ruleName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ManagedNetworkSettingsRuleArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ManagedNetworkSettingsRuleArgsPropertiesUnion item => item,
    FqdnOutboundRule item =>
      ManagedNetworkSettingsRuleArgsPropertiesUnionAsFqdnOutboundRule(item),
    PrivateEndpointOutboundRule item =>
      ManagedNetworkSettingsRuleArgsPropertiesUnionAsPrivateEndpointOutboundRule(
        item,
      ),
    ServiceTagOutboundRule item =>
      ManagedNetworkSettingsRuleArgsPropertiesUnionAsServiceTagOutboundRule(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ManagedNetworkSettingsRuleArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ManagedNetworkSettingsRuleArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'FQDN' => ManagedNetworkSettingsRuleArgsPropertiesUnionAsFqdnOutboundRule(
      FqdnOutboundRule.fromMap(map),
    ),
    'PrivateEndpoint' =>
      ManagedNetworkSettingsRuleArgsPropertiesUnionAsPrivateEndpointOutboundRule(
        PrivateEndpointOutboundRule.fromMap(map),
      ),
    'ServiceTag' =>
      ManagedNetworkSettingsRuleArgsPropertiesUnionAsServiceTagOutboundRule(
        ServiceTagOutboundRule.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ManagedNetworkSettingsRuleArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ManagedNetworkSettingsRuleArgsPropertiesUnionAsFqdnOutboundRule(
  final FqdnOutboundRule value,
) extends ManagedNetworkSettingsRuleArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FQDN', ...value.toMap()};
}

final class const ManagedNetworkSettingsRuleArgsPropertiesUnionAsPrivateEndpointOutboundRule(
  final PrivateEndpointOutboundRule value,
) extends ManagedNetworkSettingsRuleArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrivateEndpoint', ...value.toMap()};
}

final class const ManagedNetworkSettingsRuleArgsPropertiesUnionAsServiceTagOutboundRule(
  final ServiceTagOutboundRule value,
) extends ManagedNetworkSettingsRuleArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceTag', ...value.toMap()};
}
