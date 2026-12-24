// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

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
