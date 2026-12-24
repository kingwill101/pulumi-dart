import 'package:pulumi/pulumi.dart' as pulumi;

import 'fqdn_outbound_rule.dart';
import 'private_endpoint_outbound_rule.dart';
import 'service_tag_outbound_rule.dart';

/// {@template pulumi_cognitiveservices_outbound_rule_args_doc}
/// The set of arguments for OutboundRule.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_outbound_rule_args_doc}
class const OutboundRuleArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Name of the managedNetwork associated with the cognitive services account. Only 'default' is supported.
  required final pulumi.Input<String> managedNetworkName,

  /// Outbound Rule for the managed network of a cognitive services account.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the cognitive services account managed network outbound rule
  final pulumi.Input<String?>? ruleName,
}) {
  /// Typed view of [properties].
  pulumi.Output<OutboundRuleArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<OutboundRuleArgsPropertiesUnion>(
        properties,
        OutboundRuleArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'managedNetworkName': managedNetworkName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'ruleName': ?ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      managedNetworkName: pulumi.decodeInput(
        map['managedNetworkName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class OutboundRuleArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OutboundRuleArgsPropertiesUnion item => item,
    FqdnOutboundRule item => OutboundRuleArgsPropertiesUnionAsFqdnOutboundRule(
      item,
    ),
    PrivateEndpointOutboundRule item =>
      OutboundRuleArgsPropertiesUnionAsPrivateEndpointOutboundRule(item),
    ServiceTagOutboundRule item =>
      OutboundRuleArgsPropertiesUnionAsServiceTagOutboundRule(item),
    Map map => pulumi.decodeObject(
      map,
      OutboundRuleArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException('Invalid OutboundRuleArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'FQDN' => OutboundRuleArgsPropertiesUnionAsFqdnOutboundRule(
      FqdnOutboundRule.fromMap(map),
    ),
    'PrivateEndpoint' =>
      OutboundRuleArgsPropertiesUnionAsPrivateEndpointOutboundRule(
        PrivateEndpointOutboundRule.fromMap(map),
      ),
    'ServiceTag' => OutboundRuleArgsPropertiesUnionAsServiceTagOutboundRule(
      ServiceTagOutboundRule.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown OutboundRuleArgsPropertiesUnion discriminator',
    ),
  };
}

final class const OutboundRuleArgsPropertiesUnionAsFqdnOutboundRule(
  final FqdnOutboundRule value,
) extends OutboundRuleArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FQDN', ...value.toMap()};
}

final class const OutboundRuleArgsPropertiesUnionAsPrivateEndpointOutboundRule(
  final PrivateEndpointOutboundRule value,
) extends OutboundRuleArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PrivateEndpoint', ...value.toMap()};
}

final class const OutboundRuleArgsPropertiesUnionAsServiceTagOutboundRule(
  final ServiceTagOutboundRule value,
) extends OutboundRuleArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceTag', ...value.toMap()};
}
