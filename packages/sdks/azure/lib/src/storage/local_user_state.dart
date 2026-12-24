// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_user_permission_scope.dart';
import 'local_user_ssh_authorized_key.dart';

/// Input properties used for looking up and filtering LocalUser resources.
class const LocalUserState({
  /// The home directory of the Storage Account Local User.
  final pulumi.Input<String?>? homeDirectory,

  /// The name which should be used for this Storage Account Local User. Changing this forces a new Storage Account Local User to be created.
  final pulumi.Input<String?>? name,

  /// The value of the password, which is only available when `sshPasswordEnabled` is set to `true`.
  final pulumi.Input<String?>? password,

  /// One or more `permissionScope` blocks as defined below.
  final pulumi.Input<List<LocalUserPermissionScope>?>? permissionScopes,

  /// The unique Security Identifier of this Storage Account Local User.
  final pulumi.Input<String?>? sid,

  /// One or more `sshAuthorizedKey` blocks as defined below.
  final pulumi.Input<List<LocalUserSshAuthorizedKey>?>? sshAuthorizedKeys,

  /// Specifies whether SSH Key Authentication is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? sshKeyEnabled,

  /// Specifies whether SSH Password Authentication is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? sshPasswordEnabled,

  /// The ID of the Storage Account that this Storage Account Local User resides in. Changing this forces a new Storage Account Local User to be created.
  final pulumi.Input<String?>? storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'homeDirectory': ?homeDirectory,
      'name': ?name,
      'password': ?password,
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
      'sid': ?sid,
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
      'storageAccountId': ?storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      homeDirectory: pulumi.decodeOptionalInput(
        map['homeDirectory'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      permissionScopes: pulumi.decodeOptionalInput(
        map['permissionScopes'],
        (value) =>
            pulumi.decodeObjectList(value, LocalUserPermissionScope.fromMap),
      ),
      sid: pulumi.decodeOptionalInput(map['sid'], pulumi.decodeString),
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
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
