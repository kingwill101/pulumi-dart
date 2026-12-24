// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'ipsec_policy_response.dart';
import 'radius_server_response.dart';
import 'vng_client_connection_configuration_response.dart';
import 'vpn_client_revoked_certificate_response.dart';
import 'vpn_client_root_certificate_response.dart';

/// VpnClientConfiguration for P2S client.
class const VpnClientConfigurationResponse({
  /// The AADAudience property of the VirtualNetworkGateway resource for vpn client connection used for AAD authentication.
  final pulumi.Input<String?>? aadAudience,

  /// The AADIssuer property of the VirtualNetworkGateway resource for vpn client connection used for AAD authentication.
  final pulumi.Input<String?>? aadIssuer,

  /// The AADTenant property of the VirtualNetworkGateway resource for vpn client connection used for AAD authentication.
  final pulumi.Input<String?>? aadTenant,

  /// The radius server address property of the VirtualNetworkGateway resource for vpn client connection.
  final pulumi.Input<String?>? radiusServerAddress,

  /// The radius secret property of the VirtualNetworkGateway resource for vpn client connection.
  final pulumi.Input<String?>? radiusServerSecret,

  /// The radiusServers property for multiple radius server configuration.
  final pulumi.Input<List<RadiusServerResponse>?>? radiusServers,

  /// per ip address pool connection policy for virtual network gateway P2S client.
  final pulumi.Input<List<VngClientConnectionConfigurationResponse>?>?
  vngClientConnectionConfigurations,

  /// VPN authentication types for the virtual network gateway..
  final pulumi.Input<List<String>?>? vpnAuthenticationTypes,

  /// The reference to the address space resource which represents Address space for P2S VpnClient.
  final pulumi.Input<AddressSpaceResponse?>? vpnClientAddressPool,

  /// VpnClientIpsecPolicies for virtual network gateway P2S client.
  final pulumi.Input<List<IpsecPolicyResponse>?>? vpnClientIpsecPolicies,

  /// VpnClientProtocols for Virtual network gateway.
  final pulumi.Input<List<String>?>? vpnClientProtocols,

  /// VpnClientRevokedCertificate for Virtual network gateway.
  final pulumi.Input<List<VpnClientRevokedCertificateResponse>?>?
  vpnClientRevokedCertificates,

  /// VpnClientRootCertificate for virtual network gateway.
  final pulumi.Input<List<VpnClientRootCertificateResponse>?>?
  vpnClientRootCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAudience': ?aadAudience,
      'aadIssuer': ?aadIssuer,
      'aadTenant': ?aadTenant,
      'radiusServerAddress': ?radiusServerAddress,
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
      'vngClientConnectionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VngClientConnectionConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            vngClientConnectionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VngClientConnectionConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnAuthenticationTypes': ?vpnAuthenticationTypes,
      'vpnClientAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpaceResponse,
            Map<String, dynamic>
          >(vpnClientAddressPool, (value) => value.toMap()),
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
      'vpnClientProtocols': ?vpnClientProtocols,
      'vpnClientRevokedCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnClientRevokedCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            vpnClientRevokedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnClientRevokedCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnClientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnClientRootCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            vpnClientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnClientRootCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAudience: pulumi.decodeOptionalInput(
        map['aadAudience'],
        pulumi.decodeString,
      ),
      aadIssuer: pulumi.decodeOptionalInput(
        map['aadIssuer'],
        pulumi.decodeString,
      ),
      aadTenant: pulumi.decodeOptionalInput(
        map['aadTenant'],
        pulumi.decodeString,
      ),
      radiusServerAddress: pulumi.decodeOptionalInput(
        map['radiusServerAddress'],
        pulumi.decodeString,
      ),
      radiusServerSecret: pulumi.decodeOptionalInput(
        map['radiusServerSecret'],
        pulumi.decodeString,
      ),
      radiusServers: pulumi.decodeOptionalInput(
        map['radiusServers'],
        (value) => pulumi.decodeObjectList(value, RadiusServerResponse.fromMap),
      ),
      vngClientConnectionConfigurations: pulumi.decodeOptionalInput(
        map['vngClientConnectionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VngClientConnectionConfigurationResponse.fromMap,
        ),
      ),
      vpnAuthenticationTypes: pulumi.decodeOptionalInput(
        map['vpnAuthenticationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpnClientAddressPool: pulumi.decodeOptionalObjectInput(
        map['vpnClientAddressPool'],
        AddressSpaceResponse.fromMap,
      ),
      vpnClientIpsecPolicies: pulumi.decodeOptionalInput(
        map['vpnClientIpsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicyResponse.fromMap),
      ),
      vpnClientProtocols: pulumi.decodeOptionalInput(
        map['vpnClientProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpnClientRevokedCertificates: pulumi.decodeOptionalInput(
        map['vpnClientRevokedCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnClientRevokedCertificateResponse.fromMap,
        ),
      ),
      vpnClientRootCertificates: pulumi.decodeOptionalInput(
        map['vpnClientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnClientRootCertificateResponse.fromMap,
        ),
      ),
    );
  }
}
