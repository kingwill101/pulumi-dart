// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_gateway_authentication_certificate.dart';
import 'get_application_gateway_autoscale_configuration.dart';
import 'get_application_gateway_backend.dart';
import 'get_application_gateway_backend_address_pool.dart';
import 'get_application_gateway_backend_http_setting.dart';
import 'get_application_gateway_custom_error_configuration.dart';
import 'get_application_gateway_frontend_ip_configuration.dart';
import 'get_application_gateway_frontend_port.dart';
import 'get_application_gateway_gateway_ip_configuration.dart';
import 'get_application_gateway_global.dart';
import 'get_application_gateway_http_listener.dart';
import 'get_application_gateway_identity.dart';
import 'get_application_gateway_listener.dart';
import 'get_application_gateway_private_endpoint_connection.dart';
import 'get_application_gateway_private_link_configuration.dart';
import 'get_application_gateway_probe.dart';
import 'get_application_gateway_redirect_configuration.dart';
import 'get_application_gateway_request_routing_rule.dart';
import 'get_application_gateway_rewrite_rule_set.dart';
import 'get_application_gateway_routing_rule.dart';
import 'get_application_gateway_skus.dart';
import 'get_application_gateway_ssl_certificate.dart';
import 'get_application_gateway_ssl_policy.dart';
import 'get_application_gateway_ssl_profile.dart';
import 'get_application_gateway_trusted_client_certificate.dart';
import 'get_application_gateway_trusted_root_certificate.dart';
import 'get_application_gateway_url_path_map.dart';
import 'get_application_gateway_waf_configuration.dart';

/// Result data returned by getApplicationGateway.
class const GetApplicationGatewayResult({
  /// One or more `authenticationCertificate` blocks as defined below.
  final List<GetApplicationGatewayAuthenticationCertificate>?
  authenticationCertificates,

  /// An `autoscaleConfiguration` block as defined below.
  final List<GetApplicationGatewayAutoscaleConfiguration>?
  autoscaleConfigurations,

  /// One or more `backendAddressPool` blocks as defined below.
  final List<GetApplicationGatewayBackendAddressPool>? backendAddressPools,

  /// One or more `backendHttpSettings` blocks as defined below.
  final List<GetApplicationGatewayBackendHttpSetting>? backendHttpSettings,

  /// One or more `backend` blocks as defined below.
  final List<GetApplicationGatewayBackend>? backends,

  /// One or more `customErrorConfiguration` blocks as defined below.
  final List<GetApplicationGatewayCustomErrorConfiguration>?
  customErrorConfigurations,

  /// Is FIPS enabled on the Application Gateway?
  final bool? fipsEnabled,

  /// The ID of the Web Application Firewall Policy which is used as an HTTP Listener for this Path Rule.
  final String? firewallPolicyId,

  /// Is the Firewall Policy associated with the Application Gateway?
  final bool? forceFirewallPolicyAssociation,

  /// One or more `frontendIpConfiguration` blocks as defined below.
  final List<GetApplicationGatewayFrontendIpConfiguration>?
  frontendIpConfigurations,

  /// One or more `frontendPort` blocks as defined below.
  final List<GetApplicationGatewayFrontendPort>? frontendPorts,

  /// One or more `gatewayIpConfiguration` blocks as defined below.
  final List<GetApplicationGatewayGatewayIpConfiguration>?
  gatewayIpConfigurations,

  /// A `global` block as defined below.
  final List<GetApplicationGatewayGlobal>? globals,

  /// Is HTTP2 enabled on the application gateway resource?
  final bool? http2Enabled,

  /// One or more `httpListener` blocks as defined below.
  final List<GetApplicationGatewayHttpListener>? httpListeners,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetApplicationGatewayIdentity>? identities,

  /// One or more `listener` blocks as defined below.
  final List<GetApplicationGatewayListener>? listeners,

  /// The Azure region where the Application Gateway exists.
  final String? location,

  /// Unique name of the Rewrite Rule
  final String? name,
  final List<GetApplicationGatewayPrivateEndpointConnection>?
  privateEndpointConnections,

  /// One or more `privateLinkConfiguration` blocks as defined below.
  final List<GetApplicationGatewayPrivateLinkConfiguration>?
  privateLinkConfigurations,

  /// One or more `probe` blocks as defined below.
  final List<GetApplicationGatewayProbe>? probes,

  /// One or more `redirectConfiguration` blocks as defined below.
  final List<GetApplicationGatewayRedirectConfiguration>?
  redirectConfigurations,

  /// One or more `requestRoutingRule` blocks as defined below.
  final List<GetApplicationGatewayRequestRoutingRule>? requestRoutingRules,
  final String? resourceGroupName,

  /// One or more `rewriteRuleSet` blocks as defined below.
  final List<GetApplicationGatewayRewriteRuleSet>? rewriteRuleSets,

  /// One or more `routingRule` blocks as defined below.
  final List<GetApplicationGatewayRoutingRule>? routingRules,

  /// A `sku` block as defined below.
  final List<GetApplicationGatewaySkus>? skus,

  /// One or more `sslCertificate` blocks as defined below.
  final List<GetApplicationGatewaySslCertificate>? sslCertificates,

  /// a `sslPolicy` block as defined below.
  final List<GetApplicationGatewaySslPolicy>? sslPolicies,

  /// One or more `sslProfile` blocks as defined below.
  final List<GetApplicationGatewaySslProfile>? sslProfiles,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// One or more `trustedClientCertificate` blocks as defined below.
  final List<GetApplicationGatewayTrustedClientCertificate>?
  trustedClientCertificates,

  /// One or more `trustedRootCertificate` blocks as defined below.
  final List<GetApplicationGatewayTrustedRootCertificate>?
  trustedRootCertificates,

  /// One or more `urlPathMap` blocks as defined below.
  final List<GetApplicationGatewayUrlPathMap>? urlPathMaps,

  /// A `wafConfiguration` block as defined below.
  final List<GetApplicationGatewayWafConfiguration>? wafConfigurations,

  /// The list of Availability Zones in which this Application Gateway can use.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationCertificates': ?switch (authenticationCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayAuthenticationCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autoscaleConfigurations': ?switch (autoscaleConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayAutoscaleConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backendAddressPools': ?switch (backendAddressPools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayBackendAddressPool,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backendHttpSettings': ?switch (backendHttpSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayBackendHttpSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backends': ?switch (backends) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayBackend,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customErrorConfigurations': ?switch (customErrorConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayCustomErrorConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fipsEnabled': ?fipsEnabled,
      'firewallPolicyId': ?firewallPolicyId,
      'forceFirewallPolicyAssociation': ?forceFirewallPolicyAssociation,
      'frontendIpConfigurations': ?switch (frontendIpConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayFrontendIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'frontendPorts': ?switch (frontendPorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayFrontendPort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'gatewayIpConfigurations': ?switch (gatewayIpConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayGatewayIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'globals': ?switch (globals) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayGlobal,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'http2Enabled': ?http2Enabled,
      'httpListeners': ?switch (httpListeners) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayHttpListener,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'listeners': ?switch (listeners) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayListener,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayPrivateEndpointConnection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateLinkConfigurations': ?switch (privateLinkConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayPrivateLinkConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'probes': ?switch (probes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayProbe,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'redirectConfigurations': ?switch (redirectConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayRedirectConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'requestRoutingRules': ?switch (requestRoutingRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayRequestRoutingRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'rewriteRuleSets': ?switch (rewriteRuleSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayRewriteRuleSet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'routingRules': ?switch (routingRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayRoutingRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'skus': ?switch (skus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewaySkus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sslCertificates': ?switch (sslCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewaySslCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sslPolicies': ?switch (sslPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewaySslPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sslProfiles': ?switch (sslProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewaySslProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'trustedClientCertificates': ?switch (trustedClientCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayTrustedClientCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'trustedRootCertificates': ?switch (trustedRootCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayTrustedRootCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'urlPathMaps': ?switch (urlPathMaps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayUrlPathMap,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'wafConfigurations': ?switch (wafConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationGatewayWafConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationCertificates: pulumi.decodeOptional(
        map['authenticationCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayAuthenticationCertificate.fromMap,
        ),
      ),
      autoscaleConfigurations: pulumi.decodeOptional(
        map['autoscaleConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayAutoscaleConfiguration.fromMap,
        ),
      ),
      backendAddressPools: pulumi.decodeOptional(
        map['backendAddressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayBackendAddressPool.fromMap,
        ),
      ),
      backendHttpSettings: pulumi.decodeOptional(
        map['backendHttpSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayBackendHttpSetting.fromMap,
        ),
      ),
      backends: pulumi.decodeOptional(
        map['backends'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayBackend.fromMap,
        ),
      ),
      customErrorConfigurations: pulumi.decodeOptional(
        map['customErrorConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayCustomErrorConfiguration.fromMap,
        ),
      ),
      fipsEnabled: pulumi.decodeOptional(map['fipsEnabled'], pulumi.decodeBool),
      firewallPolicyId: pulumi.decodeOptional(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
      forceFirewallPolicyAssociation: pulumi.decodeOptional(
        map['forceFirewallPolicyAssociation'],
        pulumi.decodeBool,
      ),
      frontendIpConfigurations: pulumi.decodeOptional(
        map['frontendIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayFrontendIpConfiguration.fromMap,
        ),
      ),
      frontendPorts: pulumi.decodeOptional(
        map['frontendPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayFrontendPort.fromMap,
        ),
      ),
      gatewayIpConfigurations: pulumi.decodeOptional(
        map['gatewayIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayGatewayIpConfiguration.fromMap,
        ),
      ),
      globals: pulumi.decodeOptional(
        map['globals'],
        (value) =>
            pulumi.decodeObjectList(value, GetApplicationGatewayGlobal.fromMap),
      ),
      http2Enabled: pulumi.decodeOptional(
        map['http2Enabled'],
        pulumi.decodeBool,
      ),
      httpListeners: pulumi.decodeOptional(
        map['httpListeners'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayHttpListener.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayIdentity.fromMap,
        ),
      ),
      listeners: pulumi.decodeOptional(
        map['listeners'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayListener.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayPrivateEndpointConnection.fromMap,
        ),
      ),
      privateLinkConfigurations: pulumi.decodeOptional(
        map['privateLinkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayPrivateLinkConfiguration.fromMap,
        ),
      ),
      probes: pulumi.decodeOptional(
        map['probes'],
        (value) =>
            pulumi.decodeObjectList(value, GetApplicationGatewayProbe.fromMap),
      ),
      redirectConfigurations: pulumi.decodeOptional(
        map['redirectConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayRedirectConfiguration.fromMap,
        ),
      ),
      requestRoutingRules: pulumi.decodeOptional(
        map['requestRoutingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayRequestRoutingRule.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rewriteRuleSets: pulumi.decodeOptional(
        map['rewriteRuleSets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayRewriteRuleSet.fromMap,
        ),
      ),
      routingRules: pulumi.decodeOptional(
        map['routingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayRoutingRule.fromMap,
        ),
      ),
      skus: pulumi.decodeOptional(
        map['skus'],
        (value) =>
            pulumi.decodeObjectList(value, GetApplicationGatewaySkus.fromMap),
      ),
      sslCertificates: pulumi.decodeOptional(
        map['sslCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewaySslCertificate.fromMap,
        ),
      ),
      sslPolicies: pulumi.decodeOptional(
        map['sslPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewaySslPolicy.fromMap,
        ),
      ),
      sslProfiles: pulumi.decodeOptional(
        map['sslProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewaySslProfile.fromMap,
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
          GetApplicationGatewayTrustedClientCertificate.fromMap,
        ),
      ),
      trustedRootCertificates: pulumi.decodeOptional(
        map['trustedRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayTrustedRootCertificate.fromMap,
        ),
      ),
      urlPathMaps: pulumi.decodeOptional(
        map['urlPathMaps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayUrlPathMap.fromMap,
        ),
      ),
      wafConfigurations: pulumi.decodeOptional(
        map['wafConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayWafConfiguration.fromMap,
        ),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
