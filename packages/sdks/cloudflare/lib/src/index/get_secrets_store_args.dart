// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_store_filter.dart';

/// {@template pulumi_index_get_secrets_store_get_secrets_store_args_doc}
/// Arguments for getSecretsStore.
/// {@endtemplate}
/// {@macro pulumi_index_get_secrets_store_get_secrets_store_args_doc}
class const GetSecretsStoreArgs({
  /// Account Identifier
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetSecretsStoreFilter?>? filter,

  /// Store Identifier
  final pulumi.Input<String?>? storeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetSecretsStoreFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'storeId': ?storeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetSecretsStoreFilter.fromMap,
      ),
      storeId: pulumi.decodeOptionalInput(map['storeId'], pulumi.decodeString),
    );
  }
}
