// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_network_gateway_vpn_client_configuration_revoked_certificate.dart';
import 'get_virtual_network_gateway_vpn_client_configuration_root_certificate.dart';

class const GetVirtualNetworkGatewayVpnClientConfiguration({
  /// The client id of the Azure VPN application.
  /// See [Create an Active Directory (AD) tenant for P2S OpenVPN protocol connections](https://docs.microsoft.com/en-gb/azure/vpn-gateway/openvpn-azure-ad-tenant-multi-app) for values
  /// This setting is incompatible with the use of
  /// `rootCertificate` and `revokedCertificate`, `radiusServerAddress`, and `radiusServerSecret`.
  required final pulumi.Input<String> aadAudience,

  /// The STS url for your tenant
  /// This setting is incompatible with the use of
  /// `rootCertificate` and `revokedCertificate`, `radiusServerAddress`, and `radiusServerSecret`.
  required final pulumi.Input<String> aadIssuer,

  /// AzureAD Tenant URL
  /// This setting is incompatible with the use of
  /// `rootCertificate` and `revokedCertificate`, `radiusServerAddress`, and `radiusServerSecret`.
  required final pulumi.Input<String> aadTenant,

  /// The address space out of which IP addresses for
  /// vpn clients will be taken. You can provide more than one address space, e.g.
  /// in CIDR notation.
  required final pulumi.Input<List<String>> addressSpaces,

  /// The address of the Radius server.
  /// This setting is incompatible with the use of
  /// `aadTenant`, `aadAudience`, `aadIssuer`, `rootCertificate` and `revokedCertificate`.
  required final pulumi.Input<String> radiusServerAddress,

  /// The secret used by the Radius server.
  /// This setting is incompatible with the use of
  /// `aadTenant`, `aadAudience`, `aadIssuer`, `rootCertificate` and `revokedCertificate`.
  required final pulumi.Input<String> radiusServerSecret,

  /// One or more `revokedCertificate` blocks which
  /// are defined below.
  /// This setting is incompatible with the use of
  /// `aadTenant`, `aadAudience`, `aadIssuer`, `radiusServerAddress`, and `radiusServerSecret`.
  required final pulumi.Input<
    List<GetVirtualNetworkGatewayVpnClientConfigurationRevokedCertificate>
  >
  revokedCertificates,

  /// One or more `rootCertificate` blocks which are
  /// defined below. These root certificates are used to sign the client certificate
  /// used by the VPN clients to connect to the gateway.
  /// This setting is incompatible with the use of
  /// `aadTenant`, `aadAudience`, `aadIssuer`, `radiusServerAddress`, and `radiusServerSecret`.
  required final pulumi.Input<
    List<GetVirtualNetworkGatewayVpnClientConfigurationRootCertificate>
  >
  rootCertificates,

  /// List of the protocols supported by the vpn client.
  /// The supported values are `SSTP`, `IkeV2` and `OpenVPN`.
  required final pulumi.Input<List<String>> vpnClientProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAudience': aadAudience,
      'aadIssuer': aadIssuer,
      'aadTenant': aadTenant,
      'addressSpaces': addressSpaces,
      'radiusServerAddress': radiusServerAddress,
      'radiusServerSecret': radiusServerSecret,
      'revokedCertificates':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualNetworkGatewayVpnClientConfigurationRevokedCertificate
            >,
            List<Map<String, dynamic>>
          >(
            revokedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNetworkGatewayVpnClientConfigurationRevokedCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rootCertificates':
          pulumi.Input.mapInputValue<
            List<GetVirtualNetworkGatewayVpnClientConfigurationRootCertificate>,
            List<Map<String, dynamic>>
          >(
            rootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNetworkGatewayVpnClientConfigurationRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnClientProtocols': vpnClientProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAudience: pulumi.decodeInput(map['aadAudience'], pulumi.decodeString),
      aadIssuer: pulumi.decodeInput(map['aadIssuer'], pulumi.decodeString),
      aadTenant: pulumi.decodeInput(map['aadTenant'], pulumi.decodeString),
      addressSpaces: pulumi.decodeInput(
        map['addressSpaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      radiusServerAddress: pulumi.decodeInput(
        map['radiusServerAddress'],
        pulumi.decodeString,
      ),
      radiusServerSecret: pulumi.decodeInput(
        map['radiusServerSecret'],
        pulumi.decodeString,
      ),
      revokedCertificates: pulumi.decodeInput(
        map['revokedCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNetworkGatewayVpnClientConfigurationRevokedCertificate
              .fromMap,
        ),
      ),
      rootCertificates: pulumi.decodeInput(
        map['rootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNetworkGatewayVpnClientConfigurationRootCertificate.fromMap,
        ),
      ),
      vpnClientProtocols: pulumi.decodeInput(
        map['vpnClientProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
