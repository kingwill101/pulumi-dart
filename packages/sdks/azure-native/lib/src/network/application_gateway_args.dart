// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_authentication_certificate.dart';
import 'application_gateway_autoscale_configuration.dart';
import 'application_gateway_backend_address_pool.dart';
import 'application_gateway_backend_http_settings.dart';
import 'application_gateway_backend_settings.dart';
import 'application_gateway_custom_error.dart';
import 'application_gateway_frontend_ipconfiguration.dart';
import 'application_gateway_frontend_port.dart';
import 'application_gateway_global_configuration.dart';
import 'application_gateway_http_listener.dart';
import 'application_gateway_ipconfiguration.dart';
import 'application_gateway_listener.dart';
import 'application_gateway_load_distribution_policy.dart';
import 'application_gateway_private_link_configuration.dart';
import 'application_gateway_probe.dart';
import 'application_gateway_redirect_configuration.dart';
import 'application_gateway_request_routing_rule.dart';
import 'application_gateway_rewrite_rule_set.dart';
import 'application_gateway_routing_rule.dart';
import 'application_gateway_sku.dart';
import 'application_gateway_ssl_certificate.dart';
import 'application_gateway_ssl_policy.dart';
import 'application_gateway_ssl_profile.dart';
import 'application_gateway_trusted_client_certificate.dart';
import 'application_gateway_trusted_root_certificate.dart';
import 'application_gateway_url_path_map.dart';
import 'application_gateway_web_application_firewall_configuration.dart';
import 'managed_service_identity.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_application_gateway_args_doc}
/// The set of arguments for ApplicationGateway.
/// {@endtemplate}
/// {@macro pulumi_network_application_gateway_args_doc}
class const ApplicationGatewayArgs({
  /// The name of the application gateway.
  final pulumi.Input<String?>? applicationGatewayName,

  /// Authentication certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayAuthenticationCertificate>?>?
  authenticationCertificates,

  /// Autoscale Configuration.
  final pulumi.Input<ApplicationGatewayAutoscaleConfiguration?>?
  autoscaleConfiguration,

  /// Backend address pool of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayBackendAddressPool>?>?
  backendAddressPools,

  /// Backend http settings of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayBackendHttpSettings>?>?
  backendHttpSettingsCollection,

  /// Backend settings of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayBackendSettings>?>?
  backendSettingsCollection,

  /// Custom error configurations of the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayCustomError>?>?
  customErrorConfigurations,

  /// Whether FIPS is enabled on the application gateway resource.
  final pulumi.Input<bool?>? enableFips,

  /// Whether HTTP2 is enabled on the application gateway resource.
  final pulumi.Input<bool?>? enableHttp2,

  /// Reference to the FirewallPolicy resource.
  final pulumi.Input<SubResource?>? firewallPolicy,

  /// If true, associates a firewall policy with an application gateway regardless whether the policy differs from the WAF Config.
  final pulumi.Input<bool?>? forceFirewallPolicyAssociation,

  /// Frontend IP addresses of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayFrontendIPConfiguration>?>?
  frontendIPConfigurations,

  /// Frontend ports of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayFrontendPort>?>? frontendPorts,

  /// Subnets of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayIPConfiguration>?>?
  gatewayIPConfigurations,

  /// Global Configuration.
  final pulumi.Input<ApplicationGatewayGlobalConfiguration?>?
  globalConfiguration,

  /// Http listeners of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayHttpListener>?>? httpListeners,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The identity of the application gateway, if configured.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Listeners of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayListener>?>? listeners,

  /// Load distribution policies of the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayLoadDistributionPolicy>?>?
  loadDistributionPolicies,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// PrivateLink configurations on application gateway.
  final pulumi.Input<List<ApplicationGatewayPrivateLinkConfiguration>?>?
  privateLinkConfigurations,

  /// Probes of the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayProbe>?>? probes,

  /// Redirect configurations of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayRedirectConfiguration>?>?
  redirectConfigurations,

  /// Request routing rules of the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayRequestRoutingRule>?>?
  requestRoutingRules,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Rewrite rules for the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayRewriteRuleSet>?>? rewriteRuleSets,

  /// Routing rules of the application gateway resource.
  final pulumi.Input<List<ApplicationGatewayRoutingRule>?>? routingRules,

  /// SKU of the application gateway resource.
  final pulumi.Input<ApplicationGatewaySku?>? sku,

  /// SSL certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewaySslCertificate>?>? sslCertificates,

  /// SSL policy of the application gateway resource.
  final pulumi.Input<ApplicationGatewaySslPolicy?>? sslPolicy,

  /// SSL profiles of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewaySslProfile>?>? sslProfiles,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Trusted client certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayTrustedClientCertificate>?>?
  trustedClientCertificates,

  /// Trusted Root certificates of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayTrustedRootCertificate>?>?
  trustedRootCertificates,

  /// URL path map of the application gateway resource. For default limits, see [Application Gateway limits](https://docs.microsoft.com/azure/azure-subscription-service-limits#application-gateway-limits).
  final pulumi.Input<List<ApplicationGatewayUrlPathMap>?>? urlPathMaps,

  /// Web application firewall configuration.
  final pulumi.Input<ApplicationGatewayWebApplicationFirewallConfiguration?>?
  webApplicationFirewallConfiguration,

  /// A list of availability zones denoting where the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayName': ?applicationGatewayName,
      'authenticationCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayAuthenticationCertificate>,
            List<Map<String, dynamic>>
          >(
            authenticationCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayAuthenticationCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscaleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayAutoscaleConfiguration,
            Map<String, dynamic>
          >(autoscaleConfiguration, (value) => value.toMap()),
      'backendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendAddressPool>,
            List<Map<String, dynamic>>
          >(
            backendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backendHttpSettingsCollection':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendHttpSettings>,
            List<Map<String, dynamic>>
          >(
            backendHttpSettingsCollection,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendHttpSettings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backendSettingsCollection':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendSettings>,
            List<Map<String, dynamic>>
          >(
            backendSettingsCollection,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendSettings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customErrorConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayCustomError>,
            List<Map<String, dynamic>>
          >(
            customErrorConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayCustomError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableFips': ?enableFips,
      'enableHttp2': ?enableHttp2,
      'firewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(firewallPolicy, (value) => value.toMap()),
      'forceFirewallPolicyAssociation': ?forceFirewallPolicyAssociation,
      'frontendIPConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayFrontendIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            frontendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayFrontendIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'frontendPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayFrontendPort>,
            List<Map<String, dynamic>>
          >(
            frontendPorts,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayFrontendPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gatewayIPConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            gatewayIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'globalConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayGlobalConfiguration,
            Map<String, dynamic>
          >(globalConfiguration, (value) => value.toMap()),
      'httpListeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayHttpListener>,
            List<Map<String, dynamic>>
          >(
            httpListeners,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayHttpListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'listeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayListener>,
            List<Map<String, dynamic>>
          >(
            listeners,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadDistributionPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayLoadDistributionPolicy>,
            List<Map<String, dynamic>>
          >(
            loadDistributionPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayLoadDistributionPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'privateLinkConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayPrivateLinkConfiguration>,
            List<Map<String, dynamic>>
          >(
            privateLinkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayPrivateLinkConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'probes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayProbe>,
            List<Map<String, dynamic>>
          >(
            probes,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'redirectConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRedirectConfiguration>,
            List<Map<String, dynamic>>
          >(
            redirectConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRedirectConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestRoutingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRequestRoutingRule>,
            List<Map<String, dynamic>>
          >(
            requestRoutingRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRequestRoutingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'rewriteRuleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRewriteRuleSet>,
            List<Map<String, dynamic>>
          >(
            rewriteRuleSets,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRewriteRuleSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayRoutingRule>,
            List<Map<String, dynamic>>
          >(
            routingRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayRoutingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewaySku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'sslCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewaySslCertificate>,
            List<Map<String, dynamic>>
          >(
            sslCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewaySslCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sslPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewaySslPolicy,
            Map<String, dynamic>
          >(sslPolicy, (value) => value.toMap()),
      'sslProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewaySslProfile>,
            List<Map<String, dynamic>>
          >(
            sslProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewaySslProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'trustedClientCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayTrustedClientCertificate>,
            List<Map<String, dynamic>>
          >(
            trustedClientCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayTrustedClientCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trustedRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayTrustedRootCertificate>,
            List<Map<String, dynamic>>
          >(
            trustedRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayTrustedRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlPathMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayUrlPathMap>,
            List<Map<String, dynamic>>
          >(
            urlPathMaps,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayUrlPathMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webApplicationFirewallConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayWebApplicationFirewallConfiguration,
            Map<String, dynamic>
          >(webApplicationFirewallConfiguration, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayName: pulumi.decodeOptionalInput(
        map['applicationGatewayName'],
        pulumi.decodeString,
      ),
      authenticationCertificates: pulumi.decodeOptionalInput(
        map['authenticationCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayAuthenticationCertificate.fromMap,
        ),
      ),
      autoscaleConfiguration: pulumi.decodeOptionalObjectInput(
        map['autoscaleConfiguration'],
        ApplicationGatewayAutoscaleConfiguration.fromMap,
      ),
      backendAddressPools: pulumi.decodeOptionalInput(
        map['backendAddressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendAddressPool.fromMap,
        ),
      ),
      backendHttpSettingsCollection: pulumi.decodeOptionalInput(
        map['backendHttpSettingsCollection'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendHttpSettings.fromMap,
        ),
      ),
      backendSettingsCollection: pulumi.decodeOptionalInput(
        map['backendSettingsCollection'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendSettings.fromMap,
        ),
      ),
      customErrorConfigurations: pulumi.decodeOptionalInput(
        map['customErrorConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayCustomError.fromMap,
        ),
      ),
      enableFips: pulumi.decodeOptionalInput(
        map['enableFips'],
        pulumi.decodeBool,
      ),
      enableHttp2: pulumi.decodeOptionalInput(
        map['enableHttp2'],
        pulumi.decodeBool,
      ),
      firewallPolicy: pulumi.decodeOptionalObjectInput(
        map['firewallPolicy'],
        SubResource.fromMap,
      ),
      forceFirewallPolicyAssociation: pulumi.decodeOptionalInput(
        map['forceFirewallPolicyAssociation'],
        pulumi.decodeBool,
      ),
      frontendIPConfigurations: pulumi.decodeOptionalInput(
        map['frontendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayFrontendIPConfiguration.fromMap,
        ),
      ),
      frontendPorts: pulumi.decodeOptionalInput(
        map['frontendPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayFrontendPort.fromMap,
        ),
      ),
      gatewayIPConfigurations: pulumi.decodeOptionalInput(
        map['gatewayIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayIPConfiguration.fromMap,
        ),
      ),
      globalConfiguration: pulumi.decodeOptionalObjectInput(
        map['globalConfiguration'],
        ApplicationGatewayGlobalConfiguration.fromMap,
      ),
      httpListeners: pulumi.decodeOptionalInput(
        map['httpListeners'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayHttpListener.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      listeners: pulumi.decodeOptionalInput(
        map['listeners'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationGatewayListener.fromMap),
      ),
      loadDistributionPolicies: pulumi.decodeOptionalInput(
        map['loadDistributionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayLoadDistributionPolicy.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privateLinkConfigurations: pulumi.decodeOptionalInput(
        map['privateLinkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayPrivateLinkConfiguration.fromMap,
        ),
      ),
      probes: pulumi.decodeOptionalInput(
        map['probes'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationGatewayProbe.fromMap),
      ),
      redirectConfigurations: pulumi.decodeOptionalInput(
        map['redirectConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRedirectConfiguration.fromMap,
        ),
      ),
      requestRoutingRules: pulumi.decodeOptionalInput(
        map['requestRoutingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRequestRoutingRule.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rewriteRuleSets: pulumi.decodeOptionalInput(
        map['rewriteRuleSets'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRewriteRuleSet.fromMap,
        ),
      ),
      routingRules: pulumi.decodeOptionalInput(
        map['routingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayRoutingRule.fromMap,
        ),
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        ApplicationGatewaySku.fromMap,
      ),
      sslCertificates: pulumi.decodeOptionalInput(
        map['sslCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewaySslCertificate.fromMap,
        ),
      ),
      sslPolicy: pulumi.decodeOptionalObjectInput(
        map['sslPolicy'],
        ApplicationGatewaySslPolicy.fromMap,
      ),
      sslProfiles: pulumi.decodeOptionalInput(
        map['sslProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewaySslProfile.fromMap,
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
          ApplicationGatewayTrustedClientCertificate.fromMap,
        ),
      ),
      trustedRootCertificates: pulumi.decodeOptionalInput(
        map['trustedRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayTrustedRootCertificate.fromMap,
        ),
      ),
      urlPathMaps: pulumi.decodeOptionalInput(
        map['urlPathMaps'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayUrlPathMap.fromMap,
        ),
      ),
      webApplicationFirewallConfiguration: pulumi.decodeOptionalObjectInput(
        map['webApplicationFirewallConfiguration'],
        ApplicationGatewayWebApplicationFirewallConfiguration.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
