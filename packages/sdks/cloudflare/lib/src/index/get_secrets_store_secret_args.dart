// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_store_secret_filter.dart';

/// {@template pulumi_index_get_secrets_store_secret_get_secrets_store_secret_args_doc}
/// Arguments for getSecretsStoreSecret.
/// {@endtemplate}
/// {@macro pulumi_index_get_secrets_store_secret_get_secrets_store_secret_args_doc}
class const GetSecretsStoreSecretArgs({
  /// Account Identifier
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetSecretsStoreSecretFilter?>? filter,

  /// Secret identifier tag.
  final pulumi.Input<String?>? secretId,

  /// Store Identifier
  required final pulumi.Input<String> storeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetSecretsStoreSecretFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'secretId': ?secretId,
      'storeId': storeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetSecretsStoreSecretFilter.fromMap,
      ),
      secretId: pulumi.decodeOptionalInput(
        map['secretId'],
        pulumi.decodeString,
      ),
      storeId: pulumi.decodeInput(map['storeId'], pulumi.decodeString),
    );
  }
}
