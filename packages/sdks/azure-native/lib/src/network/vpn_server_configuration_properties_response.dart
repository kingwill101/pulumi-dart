// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aad_authentication_parameters_response.dart';
import 'ipsec_policy_response.dart';
import 'p2_svpn_gateway_response.dart';
import 'radius_server_response.dart';
import 'vpn_server_config_radius_client_root_certificate_response.dart';
import 'vpn_server_config_radius_server_root_certificate_response.dart';
import 'vpn_server_config_vpn_client_revoked_certificate_response.dart';
import 'vpn_server_config_vpn_client_root_certificate_response.dart';
import 'vpn_server_configuration_policy_group_response.dart';

/// Parameters for VpnServerConfiguration.
class const VpnServerConfigurationPropertiesResponse({
  /// The set of aad vpn authentication parameters.
  final pulumi.Input<AadAuthenticationParametersResponse?>?
  aadAuthenticationParameters,

  /// List of all VpnServerConfigurationPolicyGroups.
  final pulumi.Input<List<VpnServerConfigurationPolicyGroupResponse>?>?
  configurationPolicyGroups,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The name of the VpnServerConfiguration that is unique within a resource group.
  final pulumi.Input<String?>? name,

  /// List of references to P2SVpnGateways.
  required final pulumi.Input<List<P2SVpnGatewayResponse>> p2SVpnGateways,

  /// The provisioning state of the VpnServerConfiguration resource. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  required final pulumi.Input<String> provisioningState,

  /// Radius client root certificate of VpnServerConfiguration.
  final pulumi.Input<List<VpnServerConfigRadiusClientRootCertificateResponse>?>?
  radiusClientRootCertificates,

  /// The radius server address property of the VpnServerConfiguration resource for point to site client connection.
  final pulumi.Input<String?>? radiusServerAddress,

  /// Radius Server root certificate of VpnServerConfiguration.
  final pulumi.Input<List<VpnServerConfigRadiusServerRootCertificateResponse>?>?
  radiusServerRootCertificates,

  /// The radius secret property of the VpnServerConfiguration resource for point to site client connection.
  final pulumi.Input<String?>? radiusServerSecret,

  /// Multiple Radius Server configuration for VpnServerConfiguration.
  final pulumi.Input<List<RadiusServerResponse>?>? radiusServers,

  /// VPN authentication types for the VpnServerConfiguration.
  final pulumi.Input<List<String>?>? vpnAuthenticationTypes,

  /// VpnClientIpsecPolicies for VpnServerConfiguration.
  final pulumi.Input<List<IpsecPolicyResponse>?>? vpnClientIpsecPolicies,

  /// VPN client revoked certificate of VpnServerConfiguration.
  final pulumi.Input<List<VpnServerConfigVpnClientRevokedCertificateResponse>?>?
  vpnClientRevokedCertificates,

  /// VPN client root certificate of VpnServerConfiguration.
  final pulumi.Input<List<VpnServerConfigVpnClientRootCertificateResponse>?>?
  vpnClientRootCertificates,

  /// VPN protocols for the VpnServerConfiguration.
  final pulumi.Input<List<String>?>? vpnProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthenticationParameters':
          ?pulumi.Input.mapOptionalInputValue<
            AadAuthenticationParametersResponse,
            Map<String, dynamic>
          >(aadAuthenticationParameters, (value) => value.toMap()),
      'configurationPolicyGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigurationPolicyGroupResponse>,
            List<Map<String, dynamic>>
          >(
            configurationPolicyGroups,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationPolicyGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'name': ?name,
      'p2SVpnGateways':
          pulumi.Input.mapInputValue<
            List<P2SVpnGatewayResponse>,
            List<Map<String, dynamic>>
          >(
            p2SVpnGateways,
            (value) =>
                pulumi.Input.encodeList<
                  P2SVpnGatewayResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'radiusClientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigRadiusClientRootCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            radiusClientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigRadiusClientRootCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'radiusServerAddress': ?radiusServerAddress,
      'radiusServerRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigRadiusServerRootCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            radiusServerRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigRadiusServerRootCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'radiusServerSecret': ?radiusServerSecret,
      'radiusServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RadiusServerResponse>,
            List<Map<String, dynamic>>
          >(
            radiusServers,
            (value) =>
                pulumi.Input.encodeList<
                  RadiusServerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnAuthenticationTypes': ?vpnAuthenticationTypes,
      'vpnClientIpsecPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpsecPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            vpnClientIpsecPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  IpsecPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnClientRevokedCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigVpnClientRevokedCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            vpnClientRevokedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigVpnClientRevokedCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnClientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigVpnClientRootCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            vpnClientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigVpnClientRootCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnProtocols': ?vpnProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuthenticationParameters: pulumi.decodeOptionalObjectInput(
        map['aadAuthenticationParameters'],
        AadAuthenticationParametersResponse.fromMap,
      ),
      configurationPolicyGroups: pulumi.decodeOptionalInput(
        map['configurationPolicyGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationPolicyGroupResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      p2SVpnGateways: pulumi.decodeInput(
        map['p2SVpnGateways'],
        (value) =>
            pulumi.decodeObjectList(value, P2SVpnGatewayResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      radiusClientRootCertificates: pulumi.decodeOptionalInput(
        map['radiusClientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigRadiusClientRootCertificateResponse.fromMap,
        ),
      ),
      radiusServerAddress: pulumi.decodeOptionalInput(
        map['radiusServerAddress'],
        pulumi.decodeString,
      ),
      radiusServerRootCertificates: pulumi.decodeOptionalInput(
        map['radiusServerRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigRadiusServerRootCertificateResponse.fromMap,
        ),
      ),
      radiusServerSecret: pulumi.decodeOptionalInput(
        map['radiusServerSecret'],
        pulumi.decodeString,
      ),
      radiusServers: pulumi.decodeOptionalInput(
        map['radiusServers'],
        (value) => pulumi.decodeObjectList(value, RadiusServerResponse.fromMap),
      ),
      vpnAuthenticationTypes: pulumi.decodeOptionalInput(
        map['vpnAuthenticationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpnClientIpsecPolicies: pulumi.decodeOptionalInput(
        map['vpnClientIpsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicyResponse.fromMap),
      ),
      vpnClientRevokedCertificates: pulumi.decodeOptionalInput(
        map['vpnClientRevokedCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigVpnClientRevokedCertificateResponse.fromMap,
        ),
      ),
      vpnClientRootCertificates: pulumi.decodeOptionalInput(
        map['vpnClientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigVpnClientRootCertificateResponse.fromMap,
        ),
      ),
      vpnProtocols: pulumi.decodeOptionalInput(
        map['vpnProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
