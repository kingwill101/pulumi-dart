// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_identity_response.dart';
import 'server_external_administrator_response.dart';
import 'server_private_endpoint_connection_response.dart';

/// Result data returned by getServer.
class const GetServerResult({
  /// Administrator username for the server. Once created it cannot be changed.
  final String? administratorLogin,

  /// The Azure Active Directory administrator of the server. This can only be used at server create time. If used for server update, it will be ignored or it will result in an error. For updates individual APIs will need to be used.
  final ServerExternalAdministratorResponse? administrators,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Status of external governance.
  final String? externalGovernanceStatus,

  /// The Client id used for cross tenant CMK scenario
  final String? federatedClientId,

  /// The fully qualified domain name of the server.
  final String? fullyQualifiedDomainName,

  /// Resource ID.
  final String? id,

  /// The Azure Active Directory identity of the server.
  final ResourceIdentityResponse? identity,

  /// Whether or not to enable IPv6 support for this server.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  final String? isIPv6Enabled,

  /// A CMK URI of the key to use for encryption.
  final String? keyId,

  /// Kind of sql server. This is metadata used for the Azure portal experience.
  final String? kind,

  /// Resource location.
  final String? location,

  /// Minimal TLS version. Allowed values: 'None', 1.0', '1.1', '1.2', '1.3'
  final String? minimalTlsVersion,

  /// Resource name.
  final String? name,

  /// The resource id of a user assigned identity to be used by default.
  final String? primaryUserAssignedIdentityId,

  /// List of private endpoint connections on a server
  final List<ServerPrivateEndpointConnectionResponse>?
  privateEndpointConnections,

  /// Whether or not public endpoint access is allowed for this server.  Value is optional but if passed in, must be 'Enabled' or 'Disabled' or 'SecuredByPerimeter'
  final String? publicNetworkAccess,

  /// Whether or not to restrict outbound network access for this server.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  final String? restrictOutboundNetworkAccess,

  /// The state of the server.
  final String? state,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// The version of the server.
  final String? version,

  /// Whether or not existing server has a workspace created and if it allows connection from workspace
  final String? workspaceFeature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'administrators': ?administrators?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'externalGovernanceStatus': ?externalGovernanceStatus,
      'federatedClientId': ?federatedClientId,
      'fullyQualifiedDomainName': ?fullyQualifiedDomainName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'isIPv6Enabled': ?isIPv6Enabled,
      'keyId': ?keyId,
      'kind': ?kind,
      'location': ?location,
      'minimalTlsVersion': ?minimalTlsVersion,
      'name': ?name,
      'primaryUserAssignedIdentityId': ?primaryUserAssignedIdentityId,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ServerPrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'publicNetworkAccess': ?publicNetworkAccess,
      'restrictOutboundNetworkAccess': ?restrictOutboundNetworkAccess,
      'state': ?state,
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
      'workspaceFeature': ?workspaceFeature,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptional(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      administrators: pulumi.decodeNullableObject(
        map['administrators'],
        ServerExternalAdministratorResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      externalGovernanceStatus: pulumi.decodeOptional(
        map['externalGovernanceStatus'],
        pulumi.decodeString,
      ),
      federatedClientId: pulumi.decodeOptional(
        map['federatedClientId'],
        pulumi.decodeString,
      ),
      fullyQualifiedDomainName: pulumi.decodeOptional(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ResourceIdentityResponse.fromMap,
      ),
      isIPv6Enabled: pulumi.decodeOptional(
        map['isIPv6Enabled'],
        pulumi.decodeString,
      ),
      keyId: pulumi.decodeOptional(map['keyId'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      minimalTlsVersion: pulumi.decodeOptional(
        map['minimalTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryUserAssignedIdentityId: pulumi.decodeOptional(
        map['primaryUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerPrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      restrictOutboundNetworkAccess: pulumi.decodeOptional(
        map['restrictOutboundNetworkAccess'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      workspaceFeature: pulumi.decodeOptional(
        map['workspaceFeature'],
        pulumi.decodeString,
      ),
    );
  }
}
