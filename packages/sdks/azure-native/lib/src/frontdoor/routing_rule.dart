import 'package:pulumi/pulumi.dart' as pulumi;

import 'forwarding_configuration.dart';
import 'redirect_configuration.dart';
import 'routing_rule_update_parameters_web_application_firewall_policy_link.dart';
import 'sub_resource.dart';

/// A routing rule represents a specification for traffic to treat and where to send it, along with health probe information.
class const RoutingRule({
  /// Protocol schemes to match for this rule
  final pulumi.Input<List<dynamic>?>? acceptedProtocols,

  /// Whether to enable use of this rule. Permitted values are 'Enabled' or 'Disabled'
  final pulumi.Input<dynamic>? enabledState,

  /// Frontend endpoints associated with this rule
  final pulumi.Input<List<SubResource>?>? frontendEndpoints,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource name.
  final pulumi.Input<String?>? name,

  /// The route patterns of the rule.
  final pulumi.Input<List<String>?>? patternsToMatch,

  /// A reference to the routing configuration.
  final pulumi.Input<dynamic>? routeConfiguration,

  /// A reference to a specific Rules Engine Configuration to apply to this route.
  final pulumi.Input<SubResource?>? rulesEngine,

  /// Defines the Web Application Firewall policy for each routing rule (if applicable)
  final pulumi.Input<
    RoutingRuleUpdateParametersWebApplicationFirewallPolicyLink?
  >?
  webApplicationFirewallPolicyLink,
}) {
  /// Typed view of [routeConfiguration].
  pulumi.Output<RoutingRuleRouteConfigurationUnion?>?
  get routeConfigurationValue => switch (routeConfiguration) {
    null => null,
    final input => pulumi.decodeUnionInput<RoutingRuleRouteConfigurationUnion?>(
      input,
      (value) => value == null
          ? null
          : RoutingRuleRouteConfigurationUnion.fromValue(value),
    ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedProtocols': ?acceptedProtocols,
      'enabledState': ?enabledState,
      'frontendEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            frontendEndpoints,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
      'name': ?name,
      'patternsToMatch': ?patternsToMatch,
      'routeConfiguration': ?routeConfiguration,
      'rulesEngine':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(rulesEngine, (value) => value.toMap()),
      'webApplicationFirewallPolicyLink':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingRuleUpdateParametersWebApplicationFirewallPolicyLink,
            Map<String, dynamic>
          >(webApplicationFirewallPolicyLink, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedProtocols: pulumi.decodeOptionalInput(
        map['acceptedProtocols'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      frontendEndpoints: pulumi.decodeOptionalInput(
        map['frontendEndpoints'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      patternsToMatch: pulumi.decodeOptionalInput(
        map['patternsToMatch'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routeConfiguration: pulumi.decodeOptionalInput(
        map['routeConfiguration'],
        (value) => value,
      ),
      rulesEngine: pulumi.decodeOptionalObjectInput(
        map['rulesEngine'],
        SubResource.fromMap,
      ),
      webApplicationFirewallPolicyLink: pulumi.decodeOptionalObjectInput(
        map['webApplicationFirewallPolicyLink'],
        RoutingRuleUpdateParametersWebApplicationFirewallPolicyLink.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'odataType' wire property.
sealed class RoutingRuleRouteConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RoutingRuleRouteConfigurationUnion item => item,
    ForwardingConfiguration item =>
      RoutingRuleRouteConfigurationUnionAsForwardingConfiguration(item),
    RedirectConfiguration item =>
      RoutingRuleRouteConfigurationUnionAsRedirectConfiguration(item),
    Map map => pulumi.decodeObject(
      map,
      RoutingRuleRouteConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RoutingRuleRouteConfigurationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['odataType']) {
    '#Microsoft.Azure.FrontDoor.Models.FrontdoorForwardingConfiguration' =>
      RoutingRuleRouteConfigurationUnionAsForwardingConfiguration(
        ForwardingConfiguration.fromMap(map),
      ),
    '#Microsoft.Azure.FrontDoor.Models.FrontdoorRedirectConfiguration' =>
      RoutingRuleRouteConfigurationUnionAsRedirectConfiguration(
        RedirectConfiguration.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RoutingRuleRouteConfigurationUnion discriminator',
    ),
  };
}

final class const RoutingRuleRouteConfigurationUnionAsForwardingConfiguration(
  final ForwardingConfiguration value,
) extends RoutingRuleRouteConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType':
        '#Microsoft.Azure.FrontDoor.Models.FrontdoorForwardingConfiguration',
    ...value.toMap(),
  };
}

final class const RoutingRuleRouteConfigurationUnionAsRedirectConfiguration(
  final RedirectConfiguration value,
) extends RoutingRuleRouteConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType':
        '#Microsoft.Azure.FrontDoor.Models.FrontdoorRedirectConfiguration',
    ...value.toMap(),
  };
}
