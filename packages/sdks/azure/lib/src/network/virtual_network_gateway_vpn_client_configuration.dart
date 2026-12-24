// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_gateway_vpn_client_configuration_ipsec_policy.dart';
import 'virtual_network_gateway_vpn_client_configuration_radius_server.dart';
import 'virtual_network_gateway_vpn_client_configuration_revoked_certificate.dart';
import 'virtual_network_gateway_vpn_client_configuration_root_certificate.dart';
import 'virtual_network_gateway_vpn_client_configuration_virtual_network_gateway_client_connection.dart';

class const VirtualNetworkGatewayVpnClientConfiguration({
  /// The client id of the Azure VPN application.
  /// See [Create an Active Directory (AD) tenant for P2S OpenVPN protocol connections](https://docs.microsoft.com/en-gb/azure/vpn-gateway/openvpn-azure-ad-tenant-multi-app) for values
  final pulumi.Input<String?>? aadAudience,

  /// The STS url for your tenant
  final pulumi.Input<String?>? aadIssuer,

  /// AzureAD Tenant URL
  final pulumi.Input<String?>? aadTenant,

  /// The address space out of which IP addresses for vpn clients will be taken. You can provide more than one address space, e.g. in CIDR notation.
  required final pulumi.Input<List<String>> addressSpaces,

  /// An `ipsecPolicy` block as defined below.
  final pulumi.Input<VirtualNetworkGatewayVpnClientConfigurationIpsecPolicy?>?
  ipsecPolicy,

  /// The address of the Radius server.
  final pulumi.Input<String?>? radiusServerAddress,

  /// The secret used by the Radius server.
  final pulumi.Input<String?>? radiusServerSecret,

  /// One or more `radiusServer` blocks as defined below.
  final pulumi.Input<
    List<VirtualNetworkGatewayVpnClientConfigurationRadiusServer>?
  >?
  radiusServers,

  /// One or more `revokedCertificate` blocks which are defined below.
  final pulumi.Input<
    List<VirtualNetworkGatewayVpnClientConfigurationRevokedCertificate>?
  >?
  revokedCertificates,

  /// One or more `rootCertificate` blocks which are defined below. These root certificates are used to sign the client certificate used by the VPN clients to connect to the gateway.
  final pulumi.Input<
    List<VirtualNetworkGatewayVpnClientConfigurationRootCertificate>?
  >?
  rootCertificates,

  /// One or more `virtualNetworkGatewayClientConnection` blocks as defined below.
  final pulumi.Input<
    List<
      VirtualNetworkGatewayVpnClientConfigurationVirtualNetworkGatewayClientConnection
    >?
  >?
  virtualNetworkGatewayClientConnections,

  /// List of the vpn authentication types for the virtual network gateway.
  /// The supported values are `AAD`, `Radius` and `Certificate`.
  ///
  /// &gt; **Note:** `vpnAuthTypes` must be set when using multiple vpn authentication types.
  final pulumi.Input<List<String>?>? vpnAuthTypes,

  /// List of the protocols supported by the vpn client.
  /// The supported values are `SSTP`, `IkeV2` and `OpenVPN`.
  /// Values `SSTP` and `IkeV2` are incompatible with the use of
  /// `aadTenant`, `aadAudience` and `aadIssuer`.
  final pulumi.Input<List<String>?>? vpnClientProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAudience': ?aadAudience,
      'aadIssuer': ?aadIssuer,
      'aadTenant': ?aadTenant,
      'addressSpaces': addressSpaces,
      'ipsecPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewayVpnClientConfigurationIpsecPolicy,
            Map<String, dynamic>
          >(ipsecPolicy, (value) => value.toMap()),
      'radiusServerAddress': ?radiusServerAddress,
      'radiusServerSecret': ?radiusServerSecret,
      'radiusServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayVpnClientConfigurationRadiusServer>,
            List<Map<String, dynamic>>
          >(
            radiusServers,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayVpnClientConfigurationRadiusServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'revokedCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayVpnClientConfigurationRevokedCertificate>,
            List<Map<String, dynamic>>
          >(
            revokedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayVpnClientConfigurationRevokedCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayVpnClientConfigurationRootCertificate>,
            List<Map<String, dynamic>>
          >(
            rootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayVpnClientConfigurationRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualNetworkGatewayClientConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              VirtualNetworkGatewayVpnClientConfigurationVirtualNetworkGatewayClientConnection
            >,
            List<Map<String, dynamic>>
          >(
            virtualNetworkGatewayClientConnections,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayVpnClientConfigurationVirtualNetworkGatewayClientConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnAuthTypes': ?vpnAuthTypes,
      'vpnClientProtocols': ?vpnClientProtocols,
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
      addressSpaces: pulumi.decodeInput(
        map['addressSpaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipsecPolicy: pulumi.decodeOptionalObjectInput(
        map['ipsecPolicy'],
        VirtualNetworkGatewayVpnClientConfigurationIpsecPolicy.fromMap,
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
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayVpnClientConfigurationRadiusServer.fromMap,
        ),
      ),
      revokedCertificates: pulumi.decodeOptionalInput(
        map['revokedCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayVpnClientConfigurationRevokedCertificate.fromMap,
        ),
      ),
      rootCertificates: pulumi.decodeOptionalInput(
        map['rootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayVpnClientConfigurationRootCertificate.fromMap,
        ),
      ),
      virtualNetworkGatewayClientConnections: pulumi.decodeOptionalInput(
        map['virtualNetworkGatewayClientConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayVpnClientConfigurationVirtualNetworkGatewayClientConnection
              .fromMap,
        ),
      ),
      vpnAuthTypes: pulumi.decodeOptionalInput(
        map['vpnAuthTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpnClientProtocols: pulumi.decodeOptionalInput(
        map['vpnClientProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
