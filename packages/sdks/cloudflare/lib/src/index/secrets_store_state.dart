// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecretsStore resources.
class const SecretsStoreState({
  final pulumi.Input<String?>? accountId,

  /// When the secret was created.
  final pulumi.Input<String?>? created,

  /// When true, cascade-deletes all secrets in the store before deleting the store itself.
  /// Required when deleting a non-empty store. Without this parameter, attempting to
  /// delete a non-empty store returns 409.
  final pulumi.Input<bool?>? force,

  /// When the secret was modified.
  final pulumi.Input<String?>? modified,

  /// The name of the store.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'force': ?force,
      'modified': ?modified,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
