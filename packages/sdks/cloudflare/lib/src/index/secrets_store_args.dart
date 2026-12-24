// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_secrets_store_secrets_store_args_doc}
/// The set of arguments for SecretsStore.
/// {@endtemplate}
/// {@macro pulumi_index_secrets_store_secrets_store_args_doc}
class const SecretsStoreArgs({
  required final pulumi.Input<String> accountId,

  /// When true, cascade-deletes all secrets in the store before deleting the store itself.
  /// Required when deleting a non-empty store. Without this parameter, attempting to
  /// delete a non-empty store returns 409.
  final pulumi.Input<bool?>? force,

  /// The name of the store.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'force': ?force,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
