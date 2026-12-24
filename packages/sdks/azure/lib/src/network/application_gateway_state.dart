// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_authentication_certificate.dart';
import 'application_gateway_autoscale_configuration.dart';
import 'application_gateway_backend.dart';
import 'application_gateway_backend_address_pool.dart';
import 'application_gateway_backend_http_setting.dart';
import 'application_gateway_custom_error_configuration.dart';
import 'application_gateway_frontend_ip_configuration.dart';
import 'application_gateway_frontend_port.dart';
import 'application_gateway_gateway_ip_configuration.dart';
import 'application_gateway_global.dart';
import 'application_gateway_http_listener.dart';
import 'application_gateway_identity.dart';
import 'application_gateway_listener.dart';
import 'application_gateway_private_endpoint_connection.dart';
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
import 'application_gateway_waf_configuration.dart';

/// Input properties used for looking up and filtering ApplicationGateway resources.
class const ApplicationGatewayState({
  /// One or more `authenticationCertificate` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayAuthenticationCertificate>?>?
  authenticationCertificates,

  /// An `autoscaleConfiguration` block as defined below.
  final pulumi.Input<ApplicationGatewayAutoscaleConfiguration?>?
  autoscaleConfiguration,

  /// One or more `backendAddressPool` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayBackendAddressPool>?>?
  backendAddressPools,

  /// One or more `backendHttpSettings` blocks as defined below.
  ///
  /// &gt; **Note:** At least one of `backendHttpSettings` or `backend` must be specified.
  final pulumi.Input<List<ApplicationGatewayBackendHttpSetting>?>?
  backendHttpSettings,

  /// One or more `backend` blocks as defined below.
  ///
  /// &gt; **Note:** At least one of `backendHttpSettings` or `backend` must be specified.
  final pulumi.Input<List<ApplicationGatewayBackend>?>? backends,

  /// One or more `customErrorConfiguration` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayCustomErrorConfiguration>?>?
  customErrorConfigurations,
  final pulumi.Input<bool?>? enableHttp2,

  /// Is FIPS enabled on the Application Gateway?
  final pulumi.Input<bool?>? fipsEnabled,

  /// The ID of the Web Application Firewall Policy.
  final pulumi.Input<String?>? firewallPolicyId,

  /// Is the Firewall Policy associated with the Application Gateway?
  final pulumi.Input<bool?>? forceFirewallPolicyAssociation,

  /// One or more `frontendIpConfiguration` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayFrontendIpConfiguration>?>?
  frontendIpConfigurations,

  /// One or more `frontendPort` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayFrontendPort>?>? frontendPorts,

  /// One or more `gatewayIpConfiguration` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayGatewayIpConfiguration>?>?
  gatewayIpConfigurations,

  /// A `global` block as defined below.
  final pulumi.Input<ApplicationGatewayGlobal?>? global,

  /// Is HTTP2 enabled on the application gateway resource? Defaults to `false`.
  final pulumi.Input<bool?>? http2Enabled,

  /// One or more `httpListener` blocks as defined below.
  ///
  /// &gt; **Note:** At least one of `httpListener` or `listener` must be specified.
  final pulumi.Input<List<ApplicationGatewayHttpListener>?>? httpListeners,

  /// An `identity` block as defined below.
  final pulumi.Input<ApplicationGatewayIdentity?>? identity,

  /// One or more `listener` blocks as defined below.
  ///
  /// &gt; **Note:** At least one of `httpListener` or `listener` must be specified.
  final pulumi.Input<List<ApplicationGatewayListener>?>? listeners,

  /// The Azure region where the Application Gateway should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Application Gateway. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of `privateEndpointConnection` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayPrivateEndpointConnection>?>?
  privateEndpointConnections,

  /// One or more `privateLinkConfiguration` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayPrivateLinkConfiguration>?>?
  privateLinkConfigurations,

  /// One or more `probe` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayProbe>?>? probes,

  /// One or more `redirectConfiguration` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayRedirectConfiguration>?>?
  redirectConfigurations,

  /// One or more `requestRoutingRule` blocks as defined below.
  ///
  /// &gt; **Note:** At least one of `requestRoutingRule` or `routingRule` must be specified.
  final pulumi.Input<List<ApplicationGatewayRequestRoutingRule>?>?
  requestRoutingRules,

  /// The name of the resource group in which to the Application Gateway should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// One or more `rewriteRuleSet` blocks as defined below. Only valid for v2 WAF and Standard SKUs.
  final pulumi.Input<List<ApplicationGatewayRewriteRuleSet>?>? rewriteRuleSets,

  /// One or more `routingRule` blocks as defined below.
  ///
  /// &gt; **Note:** At least one of `requestRoutingRule` or `routingRule` must be specified.
  final pulumi.Input<List<ApplicationGatewayRoutingRule>?>? routingRules,

  /// A `sku` block as defined below.
  final pulumi.Input<ApplicationGatewaySku?>? sku,

  /// One or more `sslCertificate` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewaySslCertificate>?>? sslCertificates,

  /// a `sslPolicy` block as defined below.
  final pulumi.Input<ApplicationGatewaySslPolicy?>? sslPolicy,

  /// One or more `sslProfile` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewaySslProfile>?>? sslProfiles,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// One or more `trustedClientCertificate` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayTrustedClientCertificate>?>?
  trustedClientCertificates,

  /// One or more `trustedRootCertificate` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayTrustedRootCertificate>?>?
  trustedRootCertificates,

  /// One or more `urlPathMap` blocks as defined below.
  final pulumi.Input<List<ApplicationGatewayUrlPathMap>?>? urlPathMaps,

  /// A `wafConfiguration` block as defined below.
  final pulumi.Input<ApplicationGatewayWafConfiguration?>? wafConfiguration,

  /// Specifies a list of Availability Zones in which this Application Gateway should be located. Changing this forces a new Application Gateway to be created.
  ///
  /// &gt; **Note:** Availability Zones are not supported in all regions at this time, please check the [official documentation](https://docs.microsoft.com/azure/availability-zones/az-overview) for more information. They are also only supported for [v2 SKUs](https://docs.microsoft.com/azure/application-gateway/application-gateway-autoscaling-zone-redundant)
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'backendHttpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendHttpSetting>,
            List<Map<String, dynamic>>
          >(
            backendHttpSettings,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendHttpSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backends':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackend>,
            List<Map<String, dynamic>>
          >(
            backends,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackend,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customErrorConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayCustomErrorConfiguration>,
            List<Map<String, dynamic>>
          >(
            customErrorConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayCustomErrorConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableHttp2': ?enableHttp2,
      'fipsEnabled': ?fipsEnabled,
      'firewallPolicyId': ?firewallPolicyId,
      'forceFirewallPolicyAssociation': ?forceFirewallPolicyAssociation,
      'frontendIpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayFrontendIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            frontendIpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayFrontendIpConfiguration,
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
      'gatewayIpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayGatewayIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            gatewayIpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayGatewayIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'global':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayGlobal,
            Map<String, dynamic>
          >(global, (value) => value.toMap()),
      'http2Enabled': ?http2Enabled,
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
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayIdentity,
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
      'location': ?location,
      'name': ?name,
      'privateEndpointConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayPrivateEndpointConnection>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayPrivateEndpointConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'resourceGroupName': ?resourceGroupName,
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
      'wafConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayWafConfiguration,
            Map<String, dynamic>
          >(wafConfiguration, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      backendHttpSettings: pulumi.decodeOptionalInput(
        map['backendHttpSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendHttpSetting.fromMap,
        ),
      ),
      backends: pulumi.decodeOptionalInput(
        map['backends'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationGatewayBackend.fromMap),
      ),
      customErrorConfigurations: pulumi.decodeOptionalInput(
        map['customErrorConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayCustomErrorConfiguration.fromMap,
        ),
      ),
      enableHttp2: pulumi.decodeOptionalInput(
        map['enableHttp2'],
        pulumi.decodeBool,
      ),
      fipsEnabled: pulumi.decodeOptionalInput(
        map['fipsEnabled'],
        pulumi.decodeBool,
      ),
      firewallPolicyId: pulumi.decodeOptionalInput(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
      forceFirewallPolicyAssociation: pulumi.decodeOptionalInput(
        map['forceFirewallPolicyAssociation'],
        pulumi.decodeBool,
      ),
      frontendIpConfigurations: pulumi.decodeOptionalInput(
        map['frontendIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayFrontendIpConfiguration.fromMap,
        ),
      ),
      frontendPorts: pulumi.decodeOptionalInput(
        map['frontendPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayFrontendPort.fromMap,
        ),
      ),
      gatewayIpConfigurations: pulumi.decodeOptionalInput(
        map['gatewayIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayGatewayIpConfiguration.fromMap,
        ),
      ),
      global: pulumi.decodeOptionalObjectInput(
        map['global'],
        ApplicationGatewayGlobal.fromMap,
      ),
      http2Enabled: pulumi.decodeOptionalInput(
        map['http2Enabled'],
        pulumi.decodeBool,
      ),
      httpListeners: pulumi.decodeOptionalInput(
        map['httpListeners'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayHttpListener.fromMap,
        ),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ApplicationGatewayIdentity.fromMap,
      ),
      listeners: pulumi.decodeOptionalInput(
        map['listeners'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationGatewayListener.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptionalInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayPrivateEndpointConnection.fromMap,
        ),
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
      resourceGroupName: pulumi.decodeOptionalInput(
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
      wafConfiguration: pulumi.decodeOptionalObjectInput(
        map['wafConfiguration'],
        ApplicationGatewayWafConfiguration.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
