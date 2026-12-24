// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_https_configuration_response.dart';
import 'frontend_endpoint_update_parameters_web_application_firewall_policy_link_response.dart';

/// A frontend endpoint used for routing.
class const FrontendEndpointResponse({
  /// The configuration specifying how to enable HTTPS
  required final pulumi.Input<CustomHttpsConfigurationResponse>
  customHttpsConfiguration,

  /// Provisioning status of Custom Https of the frontendEndpoint.
  required final pulumi.Input<String> customHttpsProvisioningState,

  /// Provisioning substate shows the progress of custom HTTPS enabling/disabling process step by step.
  required final pulumi.Input<String> customHttpsProvisioningSubstate,

  /// The host name of the frontendEndpoint. Must be a domain name.
  final pulumi.Input<String?>? hostName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource name.
  final pulumi.Input<String?>? name,

  /// Resource status.
  required final pulumi.Input<String> resourceState,

  /// Whether to allow session affinity on this host. Valid options are 'Enabled' or 'Disabled'
  final pulumi.Input<String?>? sessionAffinityEnabledState,

  /// UNUSED. This field will be ignored. The TTL to use in seconds for session affinity, if applicable.
  final pulumi.Input<int?>? sessionAffinityTtlSeconds,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// Defines the Web Application Firewall policy for each host (if applicable)
  final pulumi.Input<
    FrontendEndpointUpdateParametersWebApplicationFirewallPolicyLinkResponse?
  >?
  webApplicationFirewallPolicyLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customHttpsConfiguration':
          pulumi.Input.mapInputValue<
            CustomHttpsConfigurationResponse,
            Map<String, dynamic>
          >(customHttpsConfiguration, (value) => value.toMap()),
      'customHttpsProvisioningState': customHttpsProvisioningState,
      'customHttpsProvisioningSubstate': customHttpsProvisioningSubstate,
      'hostName': ?hostName,
      'id': ?id,
      'name': ?name,
      'resourceState': resourceState,
      'sessionAffinityEnabledState': ?sessionAffinityEnabledState,
      'sessionAffinityTtlSeconds': ?sessionAffinityTtlSeconds,
      'type': type,
      'webApplicationFirewallPolicyLink':
          ?pulumi.Input.mapOptionalInputValue<
            FrontendEndpointUpdateParametersWebApplicationFirewallPolicyLinkResponse,
            Map<String, dynamic>
          >(webApplicationFirewallPolicyLink, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customHttpsConfiguration: pulumi.decodeObjectInput(
        map['customHttpsConfiguration'],
        CustomHttpsConfigurationResponse.fromMap,
      ),
      customHttpsProvisioningState: pulumi.decodeInput(
        map['customHttpsProvisioningState'],
        pulumi.decodeString,
      ),
      customHttpsProvisioningSubstate: pulumi.decodeInput(
        map['customHttpsProvisioningSubstate'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceState: pulumi.decodeInput(
        map['resourceState'],
        pulumi.decodeString,
      ),
      sessionAffinityEnabledState: pulumi.decodeOptionalInput(
        map['sessionAffinityEnabledState'],
        pulumi.decodeString,
      ),
      sessionAffinityTtlSeconds: pulumi.decodeOptionalInput(
        map['sessionAffinityTtlSeconds'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      webApplicationFirewallPolicyLink: pulumi.decodeOptionalObjectInput(
        map['webApplicationFirewallPolicyLink'],
        FrontendEndpointUpdateParametersWebApplicationFirewallPolicyLinkResponse
            .fromMap,
      ),
    );
  }
}
