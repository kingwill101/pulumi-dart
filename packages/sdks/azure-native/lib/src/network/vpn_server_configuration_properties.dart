// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aad_authentication_parameters.dart';
import 'ipsec_policy.dart';
import 'radius_server.dart';
import 'vpn_server_config_radius_client_root_certificate.dart';
import 'vpn_server_config_radius_server_root_certificate.dart';
import 'vpn_server_config_vpn_client_revoked_certificate.dart';
import 'vpn_server_config_vpn_client_root_certificate.dart';
import 'vpn_server_configuration_policy_group.dart';

/// Parameters for VpnServerConfiguration.
class const VpnServerConfigurationProperties({
  /// The set of aad vpn authentication parameters.
  final pulumi.Input<AadAuthenticationParameters?>? aadAuthenticationParameters,

  /// List of all VpnServerConfigurationPolicyGroups.
  final pulumi.Input<List<VpnServerConfigurationPolicyGroup>?>?
  configurationPolicyGroups,

  /// The name of the VpnServerConfiguration that is unique within a resource group.
  final pulumi.Input<String?>? name,

  /// Radius client root certificate of VpnServerConfiguration.
  final pulumi.Input<List<VpnServerConfigRadiusClientRootCertificate>?>?
  radiusClientRootCertificates,

  /// The radius server address property of the VpnServerConfiguration resource for point to site client connection.
  final pulumi.Input<String?>? radiusServerAddress,

  /// Radius Server root certificate of VpnServerConfiguration.
  final pulumi.Input<List<VpnServerConfigRadiusServerRootCertificate>?>?
  radiusServerRootCertificates,

  /// The radius secret property of the VpnServerConfiguration resource for point to site client connection.
  final pulumi.Input<String?>? radiusServerSecret,

  /// Multiple Radius Server configuration for VpnServerConfiguration.
  final pulumi.Input<List<RadiusServer>?>? radiusServers,

  /// VPN authentication types for the VpnServerConfiguration.
  final pulumi.Input<List<dynamic>?>? vpnAuthenticationTypes,

  /// VpnClientIpsecPolicies for VpnServerConfiguration.
  final pulumi.Input<List<IpsecPolicy>?>? vpnClientIpsecPolicies,

  /// VPN client revoked certificate of VpnServerConfiguration.
  final pulumi.Input<List<VpnServerConfigVpnClientRevokedCertificate>?>?
  vpnClientRevokedCertificates,

  /// VPN client root certificate of VpnServerConfiguration.
  final pulumi.Input<List<VpnServerConfigVpnClientRootCertificate>?>?
  vpnClientRootCertificates,

  /// VPN protocols for the VpnServerConfiguration.
  final pulumi.Input<List<dynamic>?>? vpnProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthenticationParameters':
          ?pulumi.Input.mapOptionalInputValue<
            AadAuthenticationParameters,
            Map<String, dynamic>
          >(aadAuthenticationParameters, (value) => value.toMap()),
      'configurationPolicyGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigurationPolicyGroup>,
            List<Map<String, dynamic>>
          >(
            configurationPolicyGroups,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationPolicyGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'radiusClientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigRadiusClientRootCertificate>,
            List<Map<String, dynamic>>
          >(
            radiusClientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigRadiusClientRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'radiusServerAddress': ?radiusServerAddress,
      'radiusServerRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigRadiusServerRootCertificate>,
            List<Map<String, dynamic>>
          >(
            radiusServerRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigRadiusServerRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'vpnAuthenticationTypes': ?vpnAuthenticationTypes,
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
      'vpnClientRevokedCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigVpnClientRevokedCertificate>,
            List<Map<String, dynamic>>
          >(
            vpnClientRevokedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigVpnClientRevokedCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnClientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigVpnClientRootCertificate>,
            List<Map<String, dynamic>>
          >(
            vpnClientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigVpnClientRootCertificate,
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
        AadAuthenticationParameters.fromMap,
      ),
      configurationPolicyGroups: pulumi.decodeOptionalInput(
        map['configurationPolicyGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationPolicyGroup.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      radiusClientRootCertificates: pulumi.decodeOptionalInput(
        map['radiusClientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigRadiusClientRootCertificate.fromMap,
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
          VpnServerConfigRadiusServerRootCertificate.fromMap,
        ),
      ),
      radiusServerSecret: pulumi.decodeOptionalInput(
        map['radiusServerSecret'],
        pulumi.decodeString,
      ),
      radiusServers: pulumi.decodeOptionalInput(
        map['radiusServers'],
        (value) => pulumi.decodeObjectList(value, RadiusServer.fromMap),
      ),
      vpnAuthenticationTypes: pulumi.decodeOptionalInput(
        map['vpnAuthenticationTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      vpnClientIpsecPolicies: pulumi.decodeOptionalInput(
        map['vpnClientIpsecPolicies'],
        (value) => pulumi.decodeObjectList(value, IpsecPolicy.fromMap),
      ),
      vpnClientRevokedCertificates: pulumi.decodeOptionalInput(
        map['vpnClientRevokedCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigVpnClientRevokedCertificate.fromMap,
        ),
      ),
      vpnClientRootCertificates: pulumi.decodeOptionalInput(
        map['vpnClientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigVpnClientRootCertificate.fromMap,
        ),
      ),
      vpnProtocols: pulumi.decodeOptionalInput(
        map['vpnProtocols'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
