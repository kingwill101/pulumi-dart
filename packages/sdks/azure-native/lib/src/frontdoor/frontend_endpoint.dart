// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontend_endpoint_update_parameters_web_application_firewall_policy_link.dart';

/// A frontend endpoint used for routing.
class const FrontendEndpoint({
  /// The host name of the frontendEndpoint. Must be a domain name.
  final pulumi.Input<String?>? hostName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource name.
  final pulumi.Input<String?>? name,

  /// Whether to allow session affinity on this host. Valid options are 'Enabled' or 'Disabled'
  final pulumi.Input<dynamic>? sessionAffinityEnabledState,

  /// UNUSED. This field will be ignored. The TTL to use in seconds for session affinity, if applicable.
  final pulumi.Input<int?>? sessionAffinityTtlSeconds,

  /// Defines the Web Application Firewall policy for each host (if applicable)
  final pulumi.Input<
    FrontendEndpointUpdateParametersWebApplicationFirewallPolicyLink?
  >?
  webApplicationFirewallPolicyLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': ?hostName,
      'id': ?id,
      'name': ?name,
      'sessionAffinityEnabledState': ?sessionAffinityEnabledState,
      'sessionAffinityTtlSeconds': ?sessionAffinityTtlSeconds,
      'webApplicationFirewallPolicyLink':
          ?pulumi.Input.mapOptionalInputValue<
            FrontendEndpointUpdateParametersWebApplicationFirewallPolicyLink,
            Map<String, dynamic>
          >(webApplicationFirewallPolicyLink, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sessionAffinityEnabledState: pulumi.decodeOptionalInput(
        map['sessionAffinityEnabledState'],
        (value) => value,
      ),
      sessionAffinityTtlSeconds: pulumi.decodeOptionalInput(
        map['sessionAffinityTtlSeconds'],
        pulumi.decodeInt,
      ),
      webApplicationFirewallPolicyLink: pulumi.decodeOptionalObjectInput(
        map['webApplicationFirewallPolicyLink'],
        FrontendEndpointUpdateParametersWebApplicationFirewallPolicyLink
            .fromMap,
      ),
    );
  }
}
