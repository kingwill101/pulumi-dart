// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_for_containers_reference_definition_response.dart';
import 'application_gateway_response.dart';
import 'managed_rules_definition_response.dart';
import 'policy_settings_response.dart';
import 'sub_resource_response.dart';
import 'web_application_firewall_custom_rule_response.dart';

/// Result data returned by getWebApplicationFirewallPolicy.
class const GetWebApplicationFirewallPolicyResult({
  /// A collection of references to application gateway for containers.
  final List<ApplicationGatewayForContainersReferenceDefinitionResponse>?
  applicationGatewayForContainers,

  /// A collection of references to application gateways.
  final List<ApplicationGatewayResponse>? applicationGateways,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The custom rules inside the policy.
  final List<WebApplicationFirewallCustomRuleResponse>? customRules,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// A collection of references to application gateway http listeners.
  final List<SubResourceResponse>? httpListeners,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Describes the managedRules structure.
  final ManagedRulesDefinitionResponse? managedRules,

  /// Resource name.
  final String? name,

  /// A collection of references to application gateway path rules.
  final List<SubResourceResponse>? pathBasedRules,

  /// The PolicySettings for policy.
  final PolicySettingsResponse? policySettings,

  /// The provisioning state of the web application firewall policy resource.
  final String? provisioningState,

  /// Resource status of the policy.
  final String? resourceState,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayForContainers':
          ?switch (applicationGatewayForContainers) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                ApplicationGatewayForContainersReferenceDefinitionResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'applicationGateways': ?switch (applicationGateways) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'customRules': ?switch (customRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            WebApplicationFirewallCustomRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'httpListeners': ?switch (httpListeners) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'managedRules': ?managedRules?.toMap(),
      'name': ?name,
      'pathBasedRules': ?switch (pathBasedRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'policySettings': ?policySettings?.toMap(),
      'provisioningState': ?provisioningState,
      'resourceState': ?resourceState,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayForContainers: pulumi.decodeOptional(
        map['applicationGatewayForContainers'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayForContainersReferenceDefinitionResponse.fromMap,
        ),
      ),
      applicationGateways: pulumi.decodeOptional(
        map['applicationGateways'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationGatewayResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customRules: pulumi.decodeOptional(
        map['customRules'],
        (value) => pulumi.decodeObjectList(
          value,
          WebApplicationFirewallCustomRuleResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      httpListeners: pulumi.decodeOptional(
        map['httpListeners'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedRules: pulumi.decodeNullableObject(
        map['managedRules'],
        ManagedRulesDefinitionResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pathBasedRules: pulumi.decodeOptional(
        map['pathBasedRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      policySettings: pulumi.decodeNullableObject(
        map['policySettings'],
        PolicySettingsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
