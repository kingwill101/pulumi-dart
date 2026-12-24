// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipsec_policy.dart';
import 'p2_svpn_server_config_radius_client_root_certificate.dart';
import 'p2_svpn_server_config_radius_server_root_certificate.dart';
import 'p2_svpn_server_config_vpn_client_revoked_certificate.dart';
import 'p2_svpn_server_config_vpn_client_root_certificate.dart';

/// Parameters for P2SVpnServerConfiguration.
class const P2SVpnServerConfigurationProperties({
  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// The name of the P2SVpnServerConfiguration that is unique within a VirtualWan in a resource group. This name can be used to access the resource along with Paren VirtualWan resource name.
  final pulumi.Input<String?>? name,

  /// Radius client root certificate of P2SVpnServerConfiguration.
  final pulumi.Input<List<P2SVpnServerConfigRadiusClientRootCertificate>?>?
  p2SVpnServerConfigRadiusClientRootCertificates,

  /// Radius Server root certificate of P2SVpnServerConfiguration.
  final pulumi.Input<List<P2SVpnServerConfigRadiusServerRootCertificate>?>?
  p2SVpnServerConfigRadiusServerRootCertificates,

  /// VPN client revoked certificate of P2SVpnServerConfiguration.
  final pulumi.Input<List<P2SVpnServerConfigVpnClientRevokedCertificate>?>?
  p2SVpnServerConfigVpnClientRevokedCertificates,

  /// VPN client root certificate of P2SVpnServerConfiguration.
  final pulumi.Input<List<P2SVpnServerConfigVpnClientRootCertificate>?>?
  p2SVpnServerConfigVpnClientRootCertificates,

  /// The radius server address property of the P2SVpnServerConfiguration resource for point to site client connection.
  final pulumi.Input<String?>? radiusServerAddress,

  /// The radius secret property of the P2SVpnServerConfiguration resource for point to site client connection.
  final pulumi.Input<String?>? radiusServerSecret,

  /// VpnClientIpsecPolicies for P2SVpnServerConfiguration.
  final pulumi.Input<List<IpsecPolicy>?>? vpnClientIpsecPolicies,

  /// VPN protocols for the P2SVpnServerConfiguration.
  final pulumi.Input<List<dynamic>?>? vpnProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'name': ?name,
      'p2SVpnServerConfigRadiusClientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<P2SVpnServerConfigRadiusClientRootCertificate>,
            List<Map<String, dynamic>>
          >(
            p2SVpnServerConfigRadiusClientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  P2SVpnServerConfigRadiusClientRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'p2SVpnServerConfigRadiusServerRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<P2SVpnServerConfigRadiusServerRootCertificate>,
            List<Map<String, dynamic>>
          >(
            p2SVpnServerConfigRadiusServerRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  P2SVpnServerConfigRadiusServerRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'p2SVpnServerConfigVpnClientRevokedCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<P2SVpnServerConfigVpnClientRevokedCertificate>,
            List<Map<String, dynamic>>
          >(
            p2SVpnServerConfigVpnClientRevokedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  P2SVpnServerConfigVpnClientRevokedCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'p2SVpnServerConfigVpnClientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<P2SVpnServerConfigVpnClientRootCertificate>,
            List<Map<String, dynamic>>
          >(
            p2SVpnServerConfigVpnClientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  P2SVpnServerConfigVpnClientRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'radiusServerAddress': ?radiusServerAddress,
      'radiusServerSecret': ?radiusServerSecret,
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
      'vpnProtocols': ?vpnProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      p2SVpnServerConfigRadiusClientRootCertificates: pulumi
          .decodeOptionalInput(
            map['p2SVpnServerConfigRadiusClientRootCertificates'],
            (value) => pulumi.decodeObjectList(
              value,
              P2SVpnServerConfigRadiusClientRootCertificate.fromMap,
            ),
          ),
      p2SVpnServerConfigRadiusServerRootCertificates: pulumi
          .decodeOptionalInput(
            map['p2SVpnServerConfigRadiusServerRootCertificates'],
            (value) => pulumi.decodeObjectList(
              value,
              P2SVpnServerConfigRadiusServerRootCertificate.fromMap,
            ),
          ),
      p2SVpnServerConfigVpnClientRevokedCertificates: pulumi
          .decodeOptionalInput(
            map['p2SVpnServerConfigVpnClientRevokedCertificates'],
            (value) => pulumi.decodeObjectList(
              value,
              P2SVpnServerConfigVpnClientRevokedCertificate.fromMap,
            ),
          ),
      p2SVpnServerConfigVpnClientRootCertificates: pulumi.decodeOptionalInput(
        map['p2SVpnServerConfigVpnClientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          P2SVpnServerConfigVpnClientRootCertificate.fromMap,
        ),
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
        (value) => pulumi.decodeObjectList(value, IpsecPolicy.fromMap),
      ),
      vpnProtocols: pulumi.decodeOptionalInput(
        map['vpnProtocols'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
