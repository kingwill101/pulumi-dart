// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_identity.dart';
import 'server_external_administrator.dart';

/// {@template pulumi_sql_server_args_doc}
/// The set of arguments for Server.
/// {@endtemplate}
/// {@macro pulumi_sql_server_args_doc}
class const ServerArgs({
  /// Administrator username for the server. Once created it cannot be changed.
  final pulumi.Input<String?>? administratorLogin,

  /// The administrator login password (required for server creation).
  final pulumi.Input<String?>? administratorLoginPassword,

  /// The Azure Active Directory administrator of the server. This can only be used at server create time. If used for server update, it will be ignored or it will result in an error. For updates individual APIs will need to be used.
  final pulumi.Input<ServerExternalAdministrator?>? administrators,

  /// The Client id used for cross tenant CMK scenario
  final pulumi.Input<String?>? federatedClientId,

  /// The Azure Active Directory identity of the server.
  final pulumi.Input<ResourceIdentity?>? identity,

  /// Whether or not to enable IPv6 support for this server.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  final pulumi.Input<dynamic>? isIPv6Enabled,

  /// A CMK URI of the key to use for encryption.
  final pulumi.Input<String?>? keyId,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Minimal TLS version. Allowed values: 'None', 1.0', '1.1', '1.2', '1.3'
  final pulumi.Input<dynamic>? minimalTlsVersion,

  /// The resource id of a user assigned identity to be used by default.
  final pulumi.Input<String?>? primaryUserAssignedIdentityId,

  /// Whether or not public endpoint access is allowed for this server.  Value is optional but if passed in, must be 'Enabled' or 'Disabled' or 'SecuredByPerimeter'
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Whether or not to restrict outbound network access for this server.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  final pulumi.Input<dynamic>? restrictOutboundNetworkAccess,

  /// The name of the server.
  final pulumi.Input<String?>? serverName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The version of the server.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'administratorLoginPassword': ?administratorLoginPassword,
      'administrators':
          ?pulumi.Input.mapOptionalInputValue<
            ServerExternalAdministrator,
            Map<String, dynamic>
          >(administrators, (value) => value.toMap()),
      'federatedClientId': ?federatedClientId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'isIPv6Enabled': ?isIPv6Enabled,
      'keyId': ?keyId,
      'location': ?location,
      'minimalTlsVersion': ?minimalTlsVersion,
      'primaryUserAssignedIdentityId': ?primaryUserAssignedIdentityId,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'restrictOutboundNetworkAccess': ?restrictOutboundNetworkAccess,
      'serverName': ?serverName,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptionalInput(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      administratorLoginPassword: pulumi.decodeOptionalInput(
        map['administratorLoginPassword'],
        pulumi.decodeString,
      ),
      administrators: pulumi.decodeOptionalObjectInput(
        map['administrators'],
        ServerExternalAdministrator.fromMap,
      ),
      federatedClientId: pulumi.decodeOptionalInput(
        map['federatedClientId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ResourceIdentity.fromMap,
      ),
      isIPv6Enabled: pulumi.decodeOptionalInput(
        map['isIPv6Enabled'],
        (value) => value,
      ),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minimalTlsVersion: pulumi.decodeOptionalInput(
        map['minimalTlsVersion'],
        (value) => value,
      ),
      primaryUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['primaryUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restrictOutboundNetworkAccess: pulumi.decodeOptionalInput(
        map['restrictOutboundNetworkAccess'],
        (value) => value,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
