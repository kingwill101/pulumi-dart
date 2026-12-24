// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_secrets_store_secret_secrets_store_secret_args_doc}
/// The set of arguments for SecretsStoreSecret.
/// {@endtemplate}
/// {@macro pulumi_index_secrets_store_secret_secrets_store_secret_args_doc}
class const SecretsStoreSecretArgs({
  /// Account Identifier
  required final pulumi.Input<String> accountId,

  /// Freeform text describing the secret
  final pulumi.Input<String?>? comment,

  /// The name of the secret
  required final pulumi.Input<String> name,

  /// The list of services that can use this secret, or null when the secret inherits its store's scopes. Set it to null in a patch to inherit again. An empty list lets no service use the secret. Explicit scopes must be listed in alphabetical order.
  final pulumi.Input<List<String>?>? scopes,

  /// Store Identifier
  required final pulumi.Input<String> storeId,

  /// The value of the secret. Maximum 64 KiB (65,536 bytes). Note that this is 'write only' - no API response will provide this value, it is only used to create/modify secrets.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'comment': ?comment,
      'name': name,
      'scopes': ?scopes,
      'storeId': storeId,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storeId: pulumi.decodeInput(map['storeId'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
