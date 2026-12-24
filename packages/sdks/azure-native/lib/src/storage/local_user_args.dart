// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permission_scope.dart';
import 'ssh_public_key.dart';

/// {@template pulumi_storage_local_user_args_doc}
/// The set of arguments for LocalUser.
/// {@endtemplate}
/// {@macro pulumi_storage_local_user_args_doc}
class const LocalUserArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// Indicates whether ACL authorization is allowed for this user. Set it to false to disallow using ACL authorization.
  final pulumi.Input<bool?>? allowAclAuthorization,

  /// Supplementary group membership. Only applicable for local users enabled for NFSv3 access.
  final pulumi.Input<List<int>?>? extendedGroups,

  /// An identifier for associating a group of users.
  final pulumi.Input<int?>? groupId,

  /// Indicates whether shared key exists. Set it to false to remove existing shared key.
  final pulumi.Input<bool?>? hasSharedKey,

  /// Indicates whether ssh key exists. Set it to false to remove existing SSH key.
  final pulumi.Input<bool?>? hasSshKey,

  /// Indicates whether ssh password exists. Set it to false to remove existing SSH password.
  final pulumi.Input<bool?>? hasSshPassword,

  /// Optional, local user home directory.
  final pulumi.Input<String?>? homeDirectory,

  /// Indicates if the local user is enabled for access with NFSv3 protocol.
  final pulumi.Input<bool?>? isNFSv3Enabled,

  /// The permission scopes of the local user.
  final pulumi.Input<List<PermissionScope>?>? permissionScopes,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Optional, local user ssh authorized keys for SFTP.
  final pulumi.Input<List<SshPublicKey>?>? sshAuthorizedKeys,

  /// The name of local user. The username must contain lowercase letters and numbers only. It must be unique only within the storage account.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'allowAclAuthorization': ?allowAclAuthorization,
      'extendedGroups': ?extendedGroups,
      'groupId': ?groupId,
      'hasSharedKey': ?hasSharedKey,
      'hasSshKey': ?hasSshKey,
      'hasSshPassword': ?hasSshPassword,
      'homeDirectory': ?homeDirectory,
      'isNFSv3Enabled': ?isNFSv3Enabled,
      'permissionScopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PermissionScope>,
            List<Map<String, dynamic>>
          >(
            permissionScopes,
            (value) =>
                pulumi.Input.encodeList<PermissionScope, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
      'sshAuthorizedKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<SshPublicKey>,
            List<Map<String, dynamic>>
          >(
            sshAuthorizedKeys,
            (value) =>
                pulumi.Input.encodeList<SshPublicKey, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      allowAclAuthorization: pulumi.decodeOptionalInput(
        map['allowAclAuthorization'],
        pulumi.decodeBool,
      ),
      extendedGroups: pulumi.decodeOptionalInput(
        map['extendedGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeInt),
      hasSharedKey: pulumi.decodeOptionalInput(
        map['hasSharedKey'],
        pulumi.decodeBool,
      ),
      hasSshKey: pulumi.decodeOptionalInput(
        map['hasSshKey'],
        pulumi.decodeBool,
      ),
      hasSshPassword: pulumi.decodeOptionalInput(
        map['hasSshPassword'],
        pulumi.decodeBool,
      ),
      homeDirectory: pulumi.decodeOptionalInput(
        map['homeDirectory'],
        pulumi.decodeString,
      ),
      isNFSv3Enabled: pulumi.decodeOptionalInput(
        map['isNFSv3Enabled'],
        pulumi.decodeBool,
      ),
      permissionScopes: pulumi.decodeOptionalInput(
        map['permissionScopes'],
        (value) => pulumi.decodeObjectList(value, PermissionScope.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sshAuthorizedKeys: pulumi.decodeOptionalInput(
        map['sshAuthorizedKeys'],
        (value) => pulumi.decodeObjectList(value, SshPublicKey.fromMap),
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
