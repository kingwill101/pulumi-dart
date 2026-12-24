// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A class representing database principal entity.
class const DatabasePrincipalResponse({
  /// Application id - relevant only for application principal type.
  final pulumi.Input<String?>? appId,

  /// Database principal email if exists.
  final pulumi.Input<String?>? email,

  /// Database principal fully qualified name.
  final pulumi.Input<String?>? fqn,

  /// Database principal name.
  required final pulumi.Input<String> name,

  /// Database principal role.
  required final pulumi.Input<String> role,

  /// The tenant name of the principal
  required final pulumi.Input<String> tenantName,

  /// Database principal type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'email': ?email,
      'fqn': ?fqn,
      'name': name,
      'role': role,
      'tenantName': tenantName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      fqn: pulumi.decodeOptionalInput(map['fqn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      tenantName: pulumi.decodeInput(map['tenantName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
