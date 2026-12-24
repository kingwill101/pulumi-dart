// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_routing_rule_forwarding_configuration.dart';
import 'frontdoor_routing_rule_redirect_configuration.dart';

class const FrontdoorRoutingRule({
  /// Protocol schemes to match for the Backend Routing Rule. Possible values are `Http` and `Https`.
  required final pulumi.Input<List<String>> acceptedProtocols,

  /// `Enable` or `Disable` use of this Backend Routing Rule. Permitted values are `true` or `false`. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// A `forwardingConfiguration` block as defined below.
  final pulumi.Input<FrontdoorRoutingRuleForwardingConfiguration?>?
  forwardingConfiguration,

  /// The names of the `frontendEndpoint` blocks within this resource to associate with this `routingRule`.
  required final pulumi.Input<List<String>> frontendEndpoints,

  /// The ID of the FrontDoor.
  final pulumi.Input<String?>? id,

  /// Specifies the name of the Routing Rule.
  required final pulumi.Input<String> name,

  /// The route patterns for the Backend Routing Rule.
  required final pulumi.Input<List<String>> patternsToMatches,

  /// A `redirectConfiguration` block as defined below.
  final pulumi.Input<FrontdoorRoutingRuleRedirectConfiguration?>?
  redirectConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedProtocols': acceptedProtocols,
      'enabled': ?enabled,
      'forwardingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorRoutingRuleForwardingConfiguration,
            Map<String, dynamic>
          >(forwardingConfiguration, (value) => value.toMap()),
      'frontendEndpoints': frontendEndpoints,
      'id': ?id,
      'name': name,
      'patternsToMatches': patternsToMatches,
      'redirectConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorRoutingRuleRedirectConfiguration,
            Map<String, dynamic>
          >(redirectConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedProtocols: pulumi.decodeInput(
        map['acceptedProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      forwardingConfiguration: pulumi.decodeOptionalObjectInput(
        map['forwardingConfiguration'],
        FrontdoorRoutingRuleForwardingConfiguration.fromMap,
      ),
      frontendEndpoints: pulumi.decodeInput(
        map['frontendEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      patternsToMatches: pulumi.decodeInput(
        map['patternsToMatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      redirectConfiguration: pulumi.decodeOptionalObjectInput(
        map['redirectConfiguration'],
        FrontdoorRoutingRuleRedirectConfiguration.fromMap,
      ),
    );
  }
}
