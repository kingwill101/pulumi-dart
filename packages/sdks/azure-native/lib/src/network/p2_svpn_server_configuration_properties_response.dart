// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipsec_policy_response.dart';
import 'p2_svpn_server_config_radius_client_root_certificate_response.dart';
import 'p2_svpn_server_config_radius_server_root_certificate_response.dart';
import 'p2_svpn_server_config_vpn_client_revoked_certificate_response.dart';
import 'p2_svpn_server_config_vpn_client_root_certificate_response.dart';
import 'sub_resource_response.dart';

/// Parameters for P2SVpnServerConfiguration.
class const P2SVpnServerConfigurationPropertiesResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// The name of the P2SVpnServerConfiguration that is unique within a VirtualWan in a resource group. This name can be used to access the resource along with Paren VirtualWan resource name.
  final pulumi.Input<String?>? name,

  /// List of references to P2SVpnGateways.
  required final pulumi.Input<List<SubResourceResponse>> p2SVpnGateways,

  /// Radius client root certificate of P2SVpnServerConfiguration.
  final pulumi.Input<
    List<P2SVpnServerConfigRadiusClientRootCertificateResponse>?
  >?
  p2SVpnServerConfigRadiusClientRootCertificates,

  /// Radius Server root certificate of P2SVpnServerConfiguration.
  final pulumi.Input<
    List<P2SVpnServerConfigRadiusServerRootCertificateResponse>?
  >?
  p2SVpnServerConfigRadiusServerRootCertificates,

  /// VPN client revoked certificate of P2SVpnServerConfiguration.
  final pulumi.Input<
    List<P2SVpnServerConfigVpnClientRevokedCertificateResponse>?
  >?
  p2SVpnServerConfigVpnClientRevokedCertificates,

  /// VPN client root certificate of P2SVpnServerConfiguration.
  final pulumi.Input<List<P2SVpnServerConfigVpnClientRootCertificateResponse>?>?
  p2SVpnServerConfigVpnClientRootCertificates,

  /// The provisioning state of the P2S VPN server configuration resource.
  required final pulumi.Input<String> provisioningState,

  /// The radius server address property of the P2SVpnServerConfiguration resource for point to site client connection.
  final pulumi.Input<String?>? radiusServerAddress,

  /// The radius secret property of the P2SVpnServerConfiguration resource for point to site client connection.
  final pulumi.Input<String?>? radiusServerSecret,

  /// VpnClientIpsecPolicies for P2SVpnServerConfiguration.
  final pulumi.Input<List<IpsecPolicyResponse>?>? vpnClientIpsecPolicies,

  /// VPN protocols for the P2SVpnServerConfiguration.
  final pulumi.Input<List<String>?>? vpnProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'name': ?name,
      'p2SVpnGateways':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            p2SVpnGateways,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'p2SVpnServerConfigRadiusClientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<P2SVpnServerConfigRadiusClientRootCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            p2SVpnServerConfigRadiusClientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  P2SVpnServerConfigRadiusClientRootCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'p2SVpnServerConfigRadiusServerRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<P2SVpnServerConfigRadiusServerRootCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            p2SVpnServerConfigRadiusServerRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  P2SVpnServerConfigRadiusServerRootCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'p2SVpnServerConfigVpnClientRevokedCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<P2SVpnServerConfigVpnClientRevokedCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            p2SVpnServerConfigVpnClientRevokedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  P2SVpnServerConfigVpnClientRevokedCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'p2SVpnServerConfigVpnClientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<P2SVpnServerConfigVpnClientRootCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            p2SVpnServerConfigVpnClientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  P2SVpnServerConfigVpnClientRootCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'radiusServerAddress': ?radiusServerAddress,
      'radiusServerSecret': ?radiusServerSecret,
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
      'vpnProtocols': ?vpnProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      p2SVpnGateways: pulumi.decodeInput(
        map['p2SVpnGateways'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      p2SVpnServerConfigRadiusClientRootCertificates: pulumi
          .decodeOptionalInput(
            map['p2SVpnServerConfigRadiusClientRootCertificates'],
            (value) => pulumi.decodeObjectList(
              value,
              P2SVpnServerConfigRadiusClientRootCertificateResponse.fromMap,
            ),
          ),
      p2SVpnServerConfigRadiusServerRootCertificates: pulumi
          .decodeOptionalInput(
            map['p2SVpnServerConfigRadiusServerRootCertificates'],
            (value) => pulumi.decodeObjectList(
              value,
              P2SVpnServerConfigRadiusServerRootCertificateResponse.fromMap,
            ),
          ),
      p2SVpnServerConfigVpnClientRevokedCertificates: pulumi
          .decodeOptionalInput(
            map['p2SVpnServerConfigVpnClientRevokedCertificates'],
            (value) => pulumi.decodeObjectList(
              value,
              P2SVpnServerConfigVpnClientRevokedCertificateResponse.fromMap,
            ),
          ),
      p2SVpnServerConfigVpnClientRootCertificates: pulumi.decodeOptionalInput(
        map['p2SVpnServerConfigVpnClientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          P2SVpnServerConfigVpnClientRootCertificateResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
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
      vpnClientIpsecPolicies: pulumi.decodeOptionalInput(
        map['vpnClientIpsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicyResponse.fromMap),
      ),
      vpnProtocols: pulumi.decodeOptionalInput(
        map['vpnProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
