// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_server_configuration_azure_active_directory_authentication.dart';
import 'vpn_server_configuration_client_revoked_certificate.dart';
import 'vpn_server_configuration_client_root_certificate.dart';
import 'vpn_server_configuration_ipsec_policy.dart';
import 'vpn_server_configuration_radius.dart';

/// {@template pulumi_network_vpn_server_configuration_vpn_server_configuration_args_doc}
/// The set of arguments for VpnServerConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_vpn_server_configuration_vpn_server_configuration_args_doc}
class const VpnServerConfigurationArgs({
  final pulumi.Input<
    List<VpnServerConfigurationAzureActiveDirectoryAuthentication>?
  >?
  azureActiveDirectoryAuthentications,
  final pulumi.Input<List<VpnServerConfigurationClientRevokedCertificate>?>?
  clientRevokedCertificates,
  final pulumi.Input<List<VpnServerConfigurationClientRootCertificate>?>?
  clientRootCertificates,

  /// A `ipsecPolicy` block as defined below.
  final pulumi.Input<VpnServerConfigurationIpsecPolicy?>? ipsecPolicy,

  /// The Azure location where this VPN Server Configuration should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The Name which should be used for this VPN Server Configuration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
  final pulumi.Input<VpnServerConfigurationRadius?>? radius,

  /// The Name of the Resource Group in which this VPN Server Configuration should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of Authentication Types applicable for this VPN Server Configuration. Possible values are `AAD` (Azure Active Directory), `Certificate` and `Radius`.
  required final pulumi.Input<List<String>> vpnAuthenticationTypes,

  /// A list of VPN Protocols to use for this Server Configuration. Possible values are `IkeV2` and `OpenVPN`.
  final pulumi.Input<List<String>?>? vpnProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureActiveDirectoryAuthentications':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigurationAzureActiveDirectoryAuthentication>,
            List<Map<String, dynamic>>
          >(
            azureActiveDirectoryAuthentications,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationAzureActiveDirectoryAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientRevokedCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigurationClientRevokedCertificate>,
            List<Map<String, dynamic>>
          >(
            clientRevokedCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationClientRevokedCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigurationClientRootCertificate>,
            List<Map<String, dynamic>>
          >(
            clientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationClientRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipsecPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VpnServerConfigurationIpsecPolicy,
            Map<String, dynamic>
          >(ipsecPolicy, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'radius':
          ?pulumi.Input.mapOptionalInputValue<
            VpnServerConfigurationRadius,
            Map<String, dynamic>
          >(radius, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vpnAuthenticationTypes': vpnAuthenticationTypes,
      'vpnProtocols': ?vpnProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureActiveDirectoryAuthentications: pulumi.decodeOptionalInput(
        map['azureActiveDirectoryAuthentications'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationAzureActiveDirectoryAuthentication.fromMap,
        ),
      ),
      clientRevokedCertificates: pulumi.decodeOptionalInput(
        map['clientRevokedCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationClientRevokedCertificate.fromMap,
        ),
      ),
      clientRootCertificates: pulumi.decodeOptionalInput(
        map['clientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationClientRootCertificate.fromMap,
        ),
      ),
      ipsecPolicy: pulumi.decodeOptionalObjectInput(
        map['ipsecPolicy'],
        VpnServerConfigurationIpsecPolicy.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      radius: pulumi.decodeOptionalObjectInput(
        map['radius'],
        VpnServerConfigurationRadius.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpnAuthenticationTypes: pulumi.decodeInput(
        map['vpnAuthenticationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpnProtocols: pulumi.decodeOptionalInput(
        map['vpnProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
