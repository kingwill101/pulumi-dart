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

/// Application gateway resource.
class const ApplicationGatewayResponse({
  /// Authentication certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<
    List<ApplicationGatewayAuthenticationCertificateResponse>?
  >?
  authenticationCertificates,

  /// Autoscale Configuration.
  final pulumi.Input<ApplicationGatewayAutoscaleConfigurationResponse?>?
  autoscaleConfiguration,

  /// Backend address pool of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayBackendAddressPoolResponse>?>?
  backendAddressPools,

  /// Backend http settings of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayBackendHttpSettingsResponse>?>?
  backendHttpSettingsCollection,

  /// Backend settings of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayBackendSettingsResponse>?>?
  backendSettingsCollection,

  /// Custom error configurations of the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayCustomErrorResponse>?>?
  customErrorConfigurations,

  /// The default predefined SSL Policy applied on the application gateway resource.
  required final pulumi.Input<String> defaultPredefinedSslPolicy,

  /// Whether FIPS is enabled on the application gateway resource.
  final pulumi.Input<bool?>? enableFips,

  /// Whether HTTP2 is enabled on the application gateway resource.
  final pulumi.Input<bool?>? enableHttp2,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Reference to the FirewallPolicy resource.
  final pulumi.Input<SubResourceResponse?>? firewallPolicy,

  /// If true, associates a firewall policy with an application gateway regardless whether the policy differs from the WAF Config.
  final pulumi.Input<bool?>? forceFirewallPolicyAssociation,

  /// Frontend IP addresses of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayFrontendIPConfigurationResponse>?>?
  frontendIPConfigurations,

  /// Frontend ports of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayFrontendPortResponse>?>?
  frontendPorts,

  /// Subnets of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayIPConfigurationResponse>?>?
  gatewayIPConfigurations,

  /// Global Configuration.
  final pulumi.Input<ApplicationGatewayGlobalConfigurationResponse?>?
  globalConfiguration,

  /// Http listeners of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayHttpListenerResponse>?>?
  httpListeners,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The identity of the application gateway, if configured.
  final pulumi.Input<ManagedServiceIdentityResponse?>? identity,

  /// Listeners of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayListenerResponse>?>? listeners,

  /// Load distribution policies of the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayLoadDistributionPolicyResponse>?>?
  loadDistributionPolicies,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// Operational state of the application gateway resource.
  required final pulumi.Input<String> operationalState,

  /// Private Endpoint connections on application gateway.
  required final pulumi.Input<
    List<ApplicationGatewayPrivateEndpointConnectionResponse>
  >
  privateEndpointConnections,

  /// PrivateLink configurations on application gateway.
  final pulumi.Input<List<ApplicationGatewayPrivateLinkConfigurationResponse>?>?
  privateLinkConfigurations,

  /// Probes of the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayProbeResponse>?>? probes,

  /// The provisioning state of the application gateway resource.
  required final pulumi.Input<String> provisioningState,

  /// Redirect configurations of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayRedirectConfigurationResponse>?>?
  redirectConfigurations,

  /// Request routing rules of the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayRequestRoutingRuleResponse>?>?
  requestRoutingRules,

  /// The resource GUID property of the application gateway resource.
  required final pulumi.Input<String> resourceGuid,

  /// Rewrite rules for the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayRewriteRuleSetResponse>?>?
  rewriteRuleSets,

  /// Routing rules of the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayRoutingRuleResponse>?>?
  routingRules,

  /// SKU of the application gateway resource.
  final pulumi.Input<ApplicationGatewaySkuResponse?>? sku,

  /// SSL certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewaySslCertificateResponse>?>?
  sslCertificates,

  /// SSL policy of the application gateway resource.
  final pulumi.Input<ApplicationGatewaySslPolicyResponse?>? sslPolicy,

  /// SSL profiles of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewaySslProfileResponse>?>? sslProfiles,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Trusted client certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayTrustedClientCertificateResponse>?>?
  trustedClientCertificates,

  /// Trusted Root certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayTrustedRootCertificateResponse>?>?
  trustedRootCertificates,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// URL path map of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayUrlPathMapResponse>?>? urlPathMaps,

  /// Web application firewall configuration.
  final pulumi.Input<
    ApplicationGatewayWebApplicationFirewallConfigurationResponse?
  >?
  webApplicationFirewallConfiguration,

  /// A list of availability zones denoting where the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayAuthenticationCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            authenticationCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayAuthenticationCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscaleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayAutoscaleConfigurationResponse,
            Map<String, dynamic>
          >(autoscaleConfiguration, (value) => value.toMap()),
      'backendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendAddressPoolResponse>,
            List<Map<String, dynamic>>
          >(
            backendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendAddressPoolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backendHttpSettingsCollection':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendHttpSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            backendHttpSettingsCollection,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendHttpSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backendSettingsCollection':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            backendSettingsCollection,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customErrorConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayCustomErrorResponse>,
            List<Map<String, dynamic>>
          >(
            customErrorConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayCustomErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultPredefinedSslPolicy': defaultPredefinedSslPolicy,
      'enableFips': ?enableFips,
      'enableHttp2': ?enableHttp2,
      'etag': etag,
      'firewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(firewallPolicy, (value) => value.toMap()),
      'forceFirewallPolicyAssociation': ?forceFirewallPolicyAssociation,
      'frontendIPConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayFrontendIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            frontendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayFrontendIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'frontendPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayFrontendPortResponse>,
            List<Map<String, dynamic>>
          >(
            frontendPorts,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayFrontendPortResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gatewayIPConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            gatewayIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'globalConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayGlobalConfigurationResponse,
            Map<String, dynamic>
          >(globalConfiguration, (value) => value.toMap()),
      'httpListeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayHttpListenerResponse>,
            List<Map<String, dynamic>>
          >(
            httpListeners,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayHttpListenerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'listeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayListenerResponse>,
            List<Map<String, dynamic>>
          >(
            listeners,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayListenerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadDistributionPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayLoadDistributionPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            loadDistributionPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayLoadDistributionPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': name,
      'operationalState': operationalState,
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<ApplicationGatewayPrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayPrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateLinkConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayPrivateLinkConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            privateLinkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayPrivateLinkConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'probes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayProbeResponse>,
            List<Map<String, dynamic>>
          >(
            probes,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayProbeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'redirectConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRedirectConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            redirectConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRedirectConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestRoutingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRequestRoutingRuleResponse>,
            List<Map<String, dynamic>>
          >(
            requestRoutingRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRequestRoutingRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGuid': resourceGuid,
      'rewriteRuleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRewriteRuleSetResponse>,
            List<Map<String, dynamic>>
          >(
            rewriteRuleSets,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRewriteRuleSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRoutingRuleResponse>,
            List<Map<String, dynamic>>
          >(
            routingRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRoutingRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewaySkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'sslCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewaySslCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            sslCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewaySslCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sslPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewaySslPolicyResponse,
            Map<String, dynamic>
          >(sslPolicy, (value) => value.toMap()),
      'sslProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewaySslProfileResponse>,
            List<Map<String, dynamic>>
          >(
            sslProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewaySslProfileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'trustedClientCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayTrustedClientCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            trustedClientCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayTrustedClientCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trustedRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayTrustedRootCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            trustedRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayTrustedRootCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'urlPathMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayUrlPathMapResponse>,
            List<Map<String, dynamic>>
          >(
            urlPathMaps,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayUrlPathMapResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webApplicationFirewallConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayWebApplicationFirewallConfigurationResponse,
            Map<String, dynamic>
          >(webApplicationFirewallConfiguration, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationCertificates: pulumi.decodeOptionalInput(
        map['authenticationCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayAuthenticationCertificateResponse.fromMap,
        ),
      ),
      autoscaleConfiguration: pulumi.decodeOptionalObjectInput(
        map['autoscaleConfiguration'],
        ApplicationGatewayAutoscaleConfigurationResponse.fromMap,
      ),
      backendAddressPools: pulumi.decodeOptionalInput(
        map['backendAddressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendAddressPoolResponse.fromMap,
        ),
      ),
      backendHttpSettingsCollection: pulumi.decodeOptionalInput(
        map['backendHttpSettingsCollection'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendHttpSettingsResponse.fromMap,
        ),
      ),
      backendSettingsCollection: pulumi.decodeOptionalInput(
        map['backendSettingsCollection'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendSettingsResponse.fromMap,
        ),
      ),
      customErrorConfigurations: pulumi.decodeOptionalInput(
        map['customErrorConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayCustomErrorResponse.fromMap,
        ),
      ),
      defaultPredefinedSslPolicy: pulumi.decodeInput(
        map['defaultPredefinedSslPolicy'],
        pulumi.decodeString,
      ),
      enableFips: pulumi.decodeOptionalInput(
        map['enableFips'],
        pulumi.decodeBool,
      ),
      enableHttp2: pulumi.decodeOptionalInput(
        map['enableHttp2'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      firewallPolicy: pulumi.decodeOptionalObjectInput(
        map['firewallPolicy'],
        SubResourceResponse.fromMap,
      ),
      forceFirewallPolicyAssociation: pulumi.decodeOptionalInput(
        map['forceFirewallPolicyAssociation'],
        pulumi.decodeBool,
      ),
      frontendIPConfigurations: pulumi.decodeOptionalInput(
        map['frontendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayFrontendIPConfigurationResponse.fromMap,
        ),
      ),
      frontendPorts: pulumi.decodeOptionalInput(
        map['frontendPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayFrontendPortResponse.fromMap,
        ),
      ),
      gatewayIPConfigurations: pulumi.decodeOptionalInput(
        map['gatewayIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayIPConfigurationResponse.fromMap,
        ),
      ),
      globalConfiguration: pulumi.decodeOptionalObjectInput(
        map['globalConfiguration'],
        ApplicationGatewayGlobalConfigurationResponse.fromMap,
      ),
      httpListeners: pulumi.decodeOptionalInput(
        map['httpListeners'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayHttpListenerResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      listeners: pulumi.decodeOptionalInput(
        map['listeners'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayListenerResponse.fromMap,
        ),
      ),
      loadDistributionPolicies: pulumi.decodeOptionalInput(
        map['loadDistributionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayLoadDistributionPolicyResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      operationalState: pulumi.decodeInput(
        map['operationalState'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayPrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      privateLinkConfigurations: pulumi.decodeOptionalInput(
        map['privateLinkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayPrivateLinkConfigurationResponse.fromMap,
        ),
      ),
      probes: pulumi.decodeOptionalInput(
        map['probes'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayProbeResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      redirectConfigurations: pulumi.decodeOptionalInput(
        map['redirectConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRedirectConfigurationResponse.fromMap,
        ),
      ),
      requestRoutingRules: pulumi.decodeOptionalInput(
        map['requestRoutingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRequestRoutingRuleResponse.fromMap,
        ),
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      rewriteRuleSets: pulumi.decodeOptionalInput(
        map['rewriteRuleSets'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRuleSetResponse.fromMap,
        ),
      ),
      routingRules: pulumi.decodeOptionalInput(
        map['routingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRoutingRuleResponse.fromMap,
        ),
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        ApplicationGatewaySkuResponse.fromMap,
      ),
      sslCertificates: pulumi.decodeOptionalInput(
        map['sslCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewaySslCertificateResponse.fromMap,
        ),
      ),
      sslPolicy: pulumi.decodeOptionalObjectInput(
        map['sslPolicy'],
        ApplicationGatewaySslPolicyResponse.fromMap,
      ),
      sslProfiles: pulumi.decodeOptionalInput(
        map['sslProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewaySslProfileResponse.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedClientCertificates: pulumi.decodeOptionalInput(
        map['trustedClientCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayTrustedClientCertificateResponse.fromMap,
        ),
      ),
      trustedRootCertificates: pulumi.decodeOptionalInput(
        map['trustedRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayTrustedRootCertificateResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      urlPathMaps: pulumi.decodeOptionalInput(
        map['urlPathMaps'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayUrlPathMapResponse.fromMap,
        ),
      ),
      webApplicationFirewallConfiguration: pulumi.decodeOptionalObjectInput(
        map['webApplicationFirewallConfiguration'],
        ApplicationGatewayWebApplicationFirewallConfigurationResponse.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
