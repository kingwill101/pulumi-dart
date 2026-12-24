// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_authentication_certificate_response.dart';
import 'application_gateway_autoscale_configuration_response.dart';
import 'application_gateway_backend_address_pool_response.dart';
import 'application_gateway_backend_http_settings_response.dart';
import 'application_gateway_backend_settings_response.dart';
import 'application_gateway_custom_error_response.dart';
import 'application_gateway_frontend_ipconfiguration_response.dart';
import 'application_gateway_frontend_port_response.dart';
import 'application_gateway_global_configuration_response.dart';
import 'application_gateway_http_listener_response.dart';
import 'application_gateway_ipconfiguration_response.dart';
import 'application_gateway_listener_response.dart';
import 'application_gateway_load_distribution_policy_response.dart';
import 'application_gateway_private_endpoint_connection_response.dart';
import 'application_gateway_private_link_configuration_response.dart';
import 'application_gateway_probe_response.dart';
import 'application_gateway_redirect_configuration_response.dart';
import 'application_gateway_request_routing_rule_response.dart';
import 'application_gateway_rewrite_rule_set_response.dart';
import 'application_gateway_routing_rule_response.dart';
import 'application_gateway_sku_response.dart';
import 'application_gateway_ssl_certificate_response.dart';
import 'application_gateway_ssl_policy_response.dart';
import 'application_gateway_ssl_profile_response.dart';
import 'application_gateway_trusted_client_certificate_response.dart';
import 'application_gateway_trusted_root_certificate_response.dart';
import 'application_gateway_url_path_map_response.dart';
import 'application_gateway_web_application_firewall_configuration_response.dart';
import 'managed_service_identity_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getApplicationGateway.
class const GetApplicationGatewayResult({
  /// Authentication certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayAuthenticationCertificateResponse>?
  authenticationCertificates,

  /// Autoscale Configuration.
  final ApplicationGatewayAutoscaleConfigurationResponse?
  autoscaleConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Backend address pool of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayBackendAddressPoolResponse>? backendAddressPools,

  /// Backend http settings of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayBackendHttpSettingsResponse>?
  backendHttpSettingsCollection,

  /// Backend settings of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayBackendSettingsResponse>?
  backendSettingsCollection,

  /// Custom error configurations of the application gateway resource.
  final List<ApplicationGatewayCustomErrorResponse>? customErrorConfigurations,

  /// The default predefined SSL Policy applied on the application gateway resource.
  final String? defaultPredefinedSslPolicy,

  /// Whether FIPS is enabled on the application gateway resource.
  final bool? enableFips,

  /// Whether HTTP2 is enabled on the application gateway resource.
  final bool? enableHttp2,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Reference to the FirewallPolicy resource.
  final SubResourceResponse? firewallPolicy,

  /// If true, associates a firewall policy with an application gateway regardless whether the policy differs from the WAF Config.
  final bool? forceFirewallPolicyAssociation,

  /// Frontend IP addresses of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayFrontendIPConfigurationResponse>?
  frontendIPConfigurations,

  /// Frontend ports of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayFrontendPortResponse>? frontendPorts,

  /// Subnets of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayIPConfigurationResponse>?
  gatewayIPConfigurations,

  /// Global Configuration.
  final ApplicationGatewayGlobalConfigurationResponse? globalConfiguration,

  /// Http listeners of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayHttpListenerResponse>? httpListeners,

  /// Resource ID.
  final String? id,

  /// The identity of the application gateway, if configured.
  final ManagedServiceIdentityResponse? identity,

  /// Listeners of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayListenerResponse>? listeners,

  /// Load distribution policies of the application gateway resource.
  final List<ApplicationGatewayLoadDistributionPolicyResponse>?
  loadDistributionPolicies,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Operational state of the application gateway resource.
  final String? operationalState,

  /// Private Endpoint connections on application gateway.
  final List<ApplicationGatewayPrivateEndpointConnectionResponse>?
  privateEndpointConnections,

  /// PrivateLink configurations on application gateway.
  final List<ApplicationGatewayPrivateLinkConfigurationResponse>?
  privateLinkConfigurations,

  /// Probes of the application gateway resource.
  final List<ApplicationGatewayProbeResponse>? probes,

  /// The provisioning state of the application gateway resource.
  final String? provisioningState,

  /// Redirect configurations of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayRedirectConfigurationResponse>?
  redirectConfigurations,

  /// Request routing rules of the application gateway resource.
  final List<ApplicationGatewayRequestRoutingRuleResponse>? requestRoutingRules,

  /// The resource GUID property of the application gateway resource.
  final String? resourceGuid,

  /// Rewrite rules for the application gateway resource.
  final List<ApplicationGatewayRewriteRuleSetResponse>? rewriteRuleSets,

  /// Routing rules of the application gateway resource.
  final List<ApplicationGatewayRoutingRuleResponse>? routingRules,

  /// SKU of the application gateway resource.
  final ApplicationGatewaySkuResponse? sku,

  /// SSL certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewaySslCertificateResponse>? sslCertificates,

  /// SSL policy of the application gateway resource.
  final ApplicationGatewaySslPolicyResponse? sslPolicy,

  /// SSL profiles of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewaySslProfileResponse>? sslProfiles,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Trusted client certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayTrustedClientCertificateResponse>?
  trustedClientCertificates,

  /// Trusted Root certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayTrustedRootCertificateResponse>?
  trustedRootCertificates,

  /// Resource type.
  final String? type,

  /// URL path map of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final List<ApplicationGatewayUrlPathMapResponse>? urlPathMaps,

  /// Web application firewall configuration.
  final ApplicationGatewayWebApplicationFirewallConfigurationResponse?
  webApplicationFirewallConfiguration,

  /// A list of availability zones denoting where the resource needs to come from.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationCertificates': ?switch (authenticationCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayAuthenticationCertificateResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autoscaleConfiguration': ?autoscaleConfiguration?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'backendAddressPools': ?switch (backendAddressPools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayBackendAddressPoolResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backendHttpSettingsCollection': ?switch (backendHttpSettingsCollection) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayBackendHttpSettingsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backendSettingsCollection': ?switch (backendSettingsCollection) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayBackendSettingsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customErrorConfigurations': ?switch (customErrorConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayCustomErrorResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'defaultPredefinedSslPolicy': ?defaultPredefinedSslPolicy,
      'enableFips': ?enableFips,
      'enableHttp2': ?enableHttp2,
      'etag': ?etag,
      'firewallPolicy': ?firewallPolicy?.toMap(),
      'forceFirewallPolicyAssociation': ?forceFirewallPolicyAssociation,
      'frontendIPConfigurations': ?switch (frontendIPConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayFrontendIPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'frontendPorts': ?switch (frontendPorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayFrontendPortResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'gatewayIPConfigurations': ?switch (gatewayIPConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayIPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'globalConfiguration': ?globalConfiguration?.toMap(),
      'httpListeners': ?switch (httpListeners) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayHttpListenerResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identity': ?identity?.toMap(),
      'listeners': ?switch (listeners) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayListenerResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'loadDistributionPolicies': ?switch (loadDistributionPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayLoadDistributionPolicyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'operationalState': ?operationalState,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayPrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateLinkConfigurations': ?switch (privateLinkConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayPrivateLinkConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'probes': ?switch (probes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayProbeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'redirectConfigurations': ?switch (redirectConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayRedirectConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'requestRoutingRules': ?switch (requestRoutingRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayRequestRoutingRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGuid': ?resourceGuid,
      'rewriteRuleSets': ?switch (rewriteRuleSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayRewriteRuleSetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'routingRules': ?switch (routingRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayRoutingRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sku': ?sku?.toMap(),
      'sslCertificates': ?switch (sslCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewaySslCertificateResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sslPolicy': ?sslPolicy?.toMap(),
      'sslProfiles': ?switch (sslProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewaySslProfileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'trustedClientCertificates': ?switch (trustedClientCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayTrustedClientCertificateResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'trustedRootCertificates': ?switch (trustedRootCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayTrustedRootCertificateResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'urlPathMaps': ?switch (urlPathMaps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationGatewayUrlPathMapResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'webApplicationFirewallConfiguration':
          ?webApplicationFirewallConfiguration?.toMap(),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationCertificates: pulumi.decodeOptional(
        map['authenticationCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayAuthenticationCertificateResponse.fromMap,
        ),
      ),
      autoscaleConfiguration: pulumi.decodeNullableObject(
        map['autoscaleConfiguration'],
        ApplicationGatewayAutoscaleConfigurationResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backendAddressPools: pulumi.decodeOptional(
        map['backendAddressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendAddressPoolResponse.fromMap,
        ),
      ),
      backendHttpSettingsCollection: pulumi.decodeOptional(
        map['backendHttpSettingsCollection'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendHttpSettingsResponse.fromMap,
        ),
      ),
      backendSettingsCollection: pulumi.decodeOptional(
        map['backendSettingsCollection'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendSettingsResponse.fromMap,
        ),
      ),
      customErrorConfigurations: pulumi.decodeOptional(
        map['customErrorConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayCustomErrorResponse.fromMap,
        ),
      ),
      defaultPredefinedSslPolicy: pulumi.decodeOptional(
        map['defaultPredefinedSslPolicy'],
        pulumi.decodeString,
      ),
      enableFips: pulumi.decodeOptional(map['enableFips'], pulumi.decodeBool),
      enableHttp2: pulumi.decodeOptional(map['enableHttp2'], pulumi.decodeBool),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      firewallPolicy: pulumi.decodeNullableObject(
        map['firewallPolicy'],
        SubResourceResponse.fromMap,
      ),
      forceFirewallPolicyAssociation: pulumi.decodeOptional(
        map['forceFirewallPolicyAssociation'],
        pulumi.decodeBool,
      ),
      frontendIPConfigurations: pulumi.decodeOptional(
        map['frontendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayFrontendIPConfigurationResponse.fromMap,
        ),
      ),
      frontendPorts: pulumi.decodeOptional(
        map['frontendPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayFrontendPortResponse.fromMap,
        ),
      ),
      gatewayIPConfigurations: pulumi.decodeOptional(
        map['gatewayIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayIPConfigurationResponse.fromMap,
        ),
      ),
      globalConfiguration: pulumi.decodeNullableObject(
        map['globalConfiguration'],
        ApplicationGatewayGlobalConfigurationResponse.fromMap,
      ),
      httpListeners: pulumi.decodeOptional(
        map['httpListeners'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayHttpListenerResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      listeners: pulumi.decodeOptional(
        map['listeners'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayListenerResponse.fromMap,
        ),
      ),
      loadDistributionPolicies: pulumi.decodeOptional(
        map['loadDistributionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayLoadDistributionPolicyResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operationalState: pulumi.decodeOptional(
        map['operationalState'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayPrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      privateLinkConfigurations: pulumi.decodeOptional(
        map['privateLinkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayPrivateLinkConfigurationResponse.fromMap,
        ),
      ),
      probes: pulumi.decodeOptional(
        map['probes'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayProbeResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      redirectConfigurations: pulumi.decodeOptional(
        map['redirectConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRedirectConfigurationResponse.fromMap,
        ),
      ),
      requestRoutingRules: pulumi.decodeOptional(
        map['requestRoutingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRequestRoutingRuleResponse.fromMap,
        ),
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      rewriteRuleSets: pulumi.decodeOptional(
        map['rewriteRuleSets'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRuleSetResponse.fromMap,
        ),
      ),
      routingRules: pulumi.decodeOptional(
        map['routingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRoutingRuleResponse.fromMap,
        ),
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        ApplicationGatewaySkuResponse.fromMap,
      ),
      sslCertificates: pulumi.decodeOptional(
        map['sslCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewaySslCertificateResponse.fromMap,
        ),
      ),
      sslPolicy: pulumi.decodeNullableObject(
        map['sslPolicy'],
        ApplicationGatewaySslPolicyResponse.fromMap,
      ),
      sslProfiles: pulumi.decodeOptional(
        map['sslProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewaySslProfileResponse.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedClientCertificates: pulumi.decodeOptional(
        map['trustedClientCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayTrustedClientCertificateResponse.fromMap,
        ),
      ),
      trustedRootCertificates: pulumi.decodeOptional(
        map['trustedRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayTrustedRootCertificateResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      urlPathMaps: pulumi.decodeOptional(
        map['urlPathMaps'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayUrlPathMapResponse.fromMap,
        ),
      ),
      webApplicationFirewallConfiguration: pulumi.decodeNullableObject(
        map['webApplicationFirewallConfiguration'],
        ApplicationGatewayWebApplicationFirewallConfigurationResponse.fromMap,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
