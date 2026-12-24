// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_rule_update_parameters_web_application_firewall_policy_link_response.dart';
import 'sub_resource_response.dart';

/// A routing rule represents a specification for traffic to treat and where to send it, along with health probe information.
class const RoutingRuleResponse({
  /// Protocol schemes to match for this rule
  final pulumi.Input<List<String>?>? acceptedProtocols,

  /// Whether to enable use of this rule. Permitted values are 'Enabled' or 'Disabled'
  final pulumi.Input<String?>? enabledState,

  /// Frontend endpoints associated with this rule
  final pulumi.Input<List<SubResourceResponse>?>? frontendEndpoints,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource name.
  final pulumi.Input<String?>? name,

  /// The route patterns of the rule.
  final pulumi.Input<List<String>?>? patternsToMatch,

  /// Resource status.
  required final pulumi.Input<String> resourceState,

  /// A reference to the routing configuration.
  final pulumi.Input<dynamic>? routeConfiguration,

  /// A reference to a specific Rules Engine Configuration to apply to this route.
  final pulumi.Input<SubResourceResponse?>? rulesEngine,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// Defines the Web Application Firewall policy for each routing rule (if applicable)
  final pulumi.Input<
    RoutingRuleUpdateParametersWebApplicationFirewallPolicyLinkResponse?
  >?
  webApplicationFirewallPolicyLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedProtocols': ?acceptedProtocols,
      'enabledState': ?enabledState,
      'frontendEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            frontendEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'name': ?name,
      'patternsToMatch': ?patternsToMatch,
      'resourceState': resourceState,
      'routeConfiguration': ?routeConfiguration,
      'rulesEngine':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(rulesEngine, (value) => value.toMap()),
      'type': type,
      'webApplicationFirewallPolicyLink':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingRuleUpdateParametersWebApplicationFirewallPolicyLinkResponse,
            Map<String, dynamic>
          >(webApplicationFirewallPolicyLink, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedProtocols: pulumi.decodeOptionalInput(
        map['acceptedProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        pulumi.decodeString,
      ),
      frontendEndpoints: pulumi.decodeOptionalInput(
        map['frontendEndpoints'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      patternsToMatch: pulumi.decodeOptionalInput(
        map['patternsToMatch'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceState: pulumi.decodeInput(
        map['resourceState'],
        pulumi.decodeString,
      ),
      routeConfiguration: pulumi.decodeOptionalInput(
        map['routeConfiguration'],
        (value) => value,
      ),
      rulesEngine: pulumi.decodeOptionalObjectInput(
        map['rulesEngine'],
        SubResourceResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      webApplicationFirewallPolicyLink: pulumi.decodeOptionalObjectInput(
        map['webApplicationFirewallPolicyLink'],
        RoutingRuleUpdateParametersWebApplicationFirewallPolicyLinkResponse
            .fromMap,
      ),
    );
  }
}
