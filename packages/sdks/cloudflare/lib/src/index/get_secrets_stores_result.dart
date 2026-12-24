// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecretsStoresResult({
  /// Account Identifier.
  required final pulumi.Input<String> accountId,

  /// When the secret was created.
  required final pulumi.Input<String> created,

  /// Store Identifier.
  required final pulumi.Input<String> id,

  /// When the secret was modified.
  required final pulumi.Input<String> modified,

  /// The name of the store.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'created': created,
      'id': id,
      'modified': modified,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modified: pulumi.decodeInput(map['modified'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
