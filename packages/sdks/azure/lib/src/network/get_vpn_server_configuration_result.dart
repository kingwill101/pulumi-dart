// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpn_server_configuration_azure_active_directory_authentication.dart';
import 'get_vpn_server_configuration_client_revoked_certificate.dart';
import 'get_vpn_server_configuration_client_root_certificate.dart';
import 'get_vpn_server_configuration_ipsec_policy.dart';
import 'get_vpn_server_configuration_radius.dart';

/// Result data returned by getVpnServerConfiguration.
class const GetVpnServerConfigurationResult({
  /// A `azureActiveDirectoryAuthentication` block as defined below.
  final List<GetVpnServerConfigurationAzureActiveDirectoryAuthentication>?
  azureActiveDirectoryAuthentications,

  /// One or more `clientRevokedCertificate` blocks as defined below.
  final List<GetVpnServerConfigurationClientRevokedCertificate>?
  clientRevokedCertificates,

  /// One or more `clientRootCertificate` blocks as defined below.
  final List<GetVpnServerConfigurationClientRootCertificate>?
  clientRootCertificates,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The `bgpSettings` block as defined below.
  final List<GetVpnServerConfigurationIpsecPolicy>? ipsecPolicies,

  /// The Azure Region where the VPN Server Configuration exists.
  final String? location,

  /// The name used to uniquely identify this certificate.
  final String? name,

  /// A `radius` block as defined below.
  final List<GetVpnServerConfigurationRadius>? radii,
  final String? resourceGroupName,

  /// A mapping of tags to assign to the VPN Server Configuration.
  final Map<String, String>? tags,

  /// The list of Authentication Types applicable for the VPN Server Configuration.
  final List<String>? vpnAuthenticationTypes,

  /// The list of VPN Protocols to use for the VPN Server Configuration.
  final List<String>? vpnProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureActiveDirectoryAuthentications':
          ?switch (azureActiveDirectoryAuthentications) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetVpnServerConfigurationAzureActiveDirectoryAuthentication,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'clientRevokedCertificates': ?switch (clientRevokedCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpnServerConfigurationClientRevokedCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clientRootCertificates': ?switch (clientRootCertificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpnServerConfigurationClientRootCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ipsecPolicies': ?switch (ipsecPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpnServerConfigurationIpsecPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'radii': ?switch (radii) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpnServerConfigurationRadius,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'vpnAuthenticationTypes': ?vpnAuthenticationTypes,
      'vpnProtocols': ?vpnProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureActiveDirectoryAuthentications: pulumi.decodeOptional(
        map['azureActiveDirectoryAuthentications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnServerConfigurationAzureActiveDirectoryAuthentication.fromMap,
        ),
      ),
      clientRevokedCertificates: pulumi.decodeOptional(
        map['clientRevokedCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnServerConfigurationClientRevokedCertificate.fromMap,
        ),
      ),
      clientRootCertificates: pulumi.decodeOptional(
        map['clientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnServerConfigurationClientRootCertificate.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipsecPolicies: pulumi.decodeOptional(
        map['ipsecPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnServerConfigurationIpsecPolicy.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      radii: pulumi.decodeOptional(
        map['radii'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnServerConfigurationRadius.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpnAuthenticationTypes: pulumi.decodeOptional(
        map['vpnAuthenticationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpnProtocols: pulumi.decodeOptional(
        map['vpnProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
