// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_user_permission_scope.dart';
import 'local_user_ssh_authorized_key.dart';

/// {@template pulumi_storage_local_user_local_user_args_doc}
/// The set of arguments for LocalUser.
/// {@endtemplate}
/// {@macro pulumi_storage_local_user_local_user_args_doc}
class const LocalUserArgs({
  /// The home directory of the Storage Account Local User.
  final pulumi.Input<String?>? homeDirectory,

  /// The name which should be used for this Storage Account Local User. Changing this forces a new Storage Account Local User to be created.
  final pulumi.Input<String?>? name,

  /// One or more `permissionScope` blocks as defined below.
  final pulumi.Input<List<LocalUserPermissionScope>?>? permissionScopes,

  /// One or more `sshAuthorizedKey` blocks as defined below.
  final pulumi.Input<List<LocalUserSshAuthorizedKey>?>? sshAuthorizedKeys,

  /// Specifies whether SSH Key Authentication is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? sshKeyEnabled,

  /// Specifies whether SSH Password Authentication is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? sshPasswordEnabled,

  /// The ID of the Storage Account that this Storage Account Local User resides in. Changing this forces a new Storage Account Local User to be created.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'homeDirectory': ?homeDirectory,
      'name': ?name,
      'permissionScopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<LocalUserPermissionScope>,
            List<Map<String, dynamic>>
          >(
            permissionScopes,
            (value) =>
                pulumi.Input.encodeList<
                  LocalUserPermissionScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sshAuthorizedKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<LocalUserSshAuthorizedKey>,
            List<Map<String, dynamic>>
          >(
            sshAuthorizedKeys,
            (value) =>
                pulumi.Input.encodeList<
                  LocalUserSshAuthorizedKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sshKeyEnabled': ?sshKeyEnabled,
      'sshPasswordEnabled': ?sshPasswordEnabled,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      homeDirectory: pulumi.decodeOptionalInput(
        map['homeDirectory'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissionScopes: pulumi.decodeOptionalInput(
        map['permissionScopes'],
        (value) =>
            pulumi.decodeObjectList(value, LocalUserPermissionScope.fromMap),
      ),
      sshAuthorizedKeys: pulumi.decodeOptionalInput(
        map['sshAuthorizedKeys'],
        (value) =>
            pulumi.decodeObjectList(value, LocalUserSshAuthorizedKey.fromMap),
      ),
      sshKeyEnabled: pulumi.decodeOptionalInput(
        map['sshKeyEnabled'],
        pulumi.decodeBool,
      ),
      sshPasswordEnabled: pulumi.decodeOptionalInput(
        map['sshPasswordEnabled'],
        pulumi.decodeBool,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
