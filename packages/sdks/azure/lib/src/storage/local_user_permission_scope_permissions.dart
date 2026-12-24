// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LocalUserPermissionScopePermissions({
  /// Specifies if the Local User has the create permission for this scope. Defaults to `false`.
  final pulumi.Input<bool?>? create,

  /// Specifies if the Local User has the delete permission for this scope. Defaults to `false`.
  final pulumi.Input<bool?>? delete,

  /// Specifies if the Local User has the list permission for this scope. Defaults to `false`.
  final pulumi.Input<bool?>? list,

  /// Specifies if the Local User has the read permission for this scope. Defaults to `false`.
  final pulumi.Input<bool?>? read,

  /// Specifies if the Local User has the write permission for this scope. Defaults to `false`.
  final pulumi.Input<bool?>? write,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'create': ?create,
      'delete': ?delete,
      'list': ?list,
      'read': ?read,
      'write': ?write,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      create: pulumi.decodeOptionalInput(map['create'], pulumi.decodeBool),
      delete: pulumi.decodeOptionalInput(map['delete'], pulumi.decodeBool),
      list: pulumi.decodeOptionalInput(map['list'], pulumi.decodeBool),
      read: pulumi.decodeOptionalInput(map['read'], pulumi.decodeBool),
      write: pulumi.decodeOptionalInput(map['write'], pulumi.decodeBool),
    );
  }
}
