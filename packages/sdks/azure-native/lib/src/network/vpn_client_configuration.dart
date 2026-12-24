// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space.dart';
import 'ipsec_policy.dart';
import 'radius_server.dart';
import 'vng_client_connection_configuration.dart';
import 'vpn_client_revoked_certificate.dart';
import 'vpn_client_root_certificate.dart';

/// VpnClientConfiguration for P2S client.
class const VpnClientConfiguration({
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
  final pulumi.Input<List<RadiusServer>?>? radiusServers,

  /// per ip address pool connection policy for virtual network gateway P2S client.
  final pulumi.Input<List<VngClientConnectionConfiguration>?>?
  vngClientConnectionConfigurations,

  /// VPN authentication types for the virtual network gateway..
  final pulumi.Input<List<dynamic>?>? vpnAuthenticationTypes,

  /// The reference to the address space resource which represents Address space for P2S VpnClient.
  final pulumi.Input<AddressSpace?>? vpnClientAddressPool,

  /// VpnClientIpsecPolicies for virtual network gateway P2S client.
  final pulumi.Input<List<IpsecPolicy>?>? vpnClientIpsecPolicies,

  /// VpnClientProtocols for Virtual network gateway.
  final pulumi.Input<List<dynamic>?>? vpnClientProtocols,

  /// VpnClientRevokedCertificate for Virtual network gateway.
  final pulumi.Input<List<VpnClientRevokedCertificate>?>?
  vpnClientRevokedCertificates,

  /// VpnClientRootCertificate for virtual network gateway.
  final pulumi.Input<List<VpnClientRootCertificate>?>?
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
            List<RadiusServer>,
            List<Map<String, dynamic>>
          >(
            radiusServers,
            (value) =>
                pulumi.Input.encodeList<RadiusServer, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vngClientConnectionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VngClientConnectionConfiguration>,
            List<Map<String, dynamic>>
          >(
            vngClientConnectionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VngClientConnectionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnAuthenticationTypes': ?vpnAuthenticationTypes,
      'vpnClientAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpace,
            Map<String, dynamic>
          >(vpnClientAddressPool, (value) => value.toMap()),
      'vpnClientIpsecPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpsecPolicy>,
            List<Map<String, dynamic>>
          >(
            vpnClientIpsecPolicies,
            (value) =>
                pulumi.Input.encodeList<IpsecPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vpnClientProtocols': ?vpnClientProtocols,
      'vpnClientRevokedCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnClientRevokedCertificate>,
            List<Map<String, dynamic>>
          >(
            vpnClientRevokedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnClientRevokedCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnClientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnClientRootCertificate>,
            List<Map<String, dynamic>>
          >(
            vpnClientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnClientRootCertificate,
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
        (value) => pulumi.decodeObjectList(value, RadiusServer.fromMap),
      ),
      vngClientConnectionConfigurations: pulumi.decodeOptionalInput(
        map['vngClientConnectionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VngClientConnectionConfiguration.fromMap,
        ),
      ),
      vpnAuthenticationTypes: pulumi.decodeOptionalInput(
        map['vpnAuthenticationTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      vpnClientAddressPool: pulumi.decodeOptionalObjectInput(
        map['vpnClientAddressPool'],
        AddressSpace.fromMap,
      ),
      vpnClientIpsecPolicies: pulumi.decodeOptionalInput(
        map['vpnClientIpsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicy.fromMap),
      ),
      vpnClientProtocols: pulumi.decodeOptionalInput(
        map['vpnClientProtocols'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      vpnClientRevokedCertificates: pulumi.decodeOptionalInput(
        map['vpnClientRevokedCertificates'],
        (value) =>
            pulumi.decodeObjectList(value, VpnClientRevokedCertificate.fromMap),
      ),
      vpnClientRootCertificates: pulumi.decodeOptionalInput(
        map['vpnClientRootCertificates'],
        (value) =>
            pulumi.decodeObjectList(value, VpnClientRootCertificate.fromMap),
      ),
    );
  }
}
