// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_secrets_store_secrets_get_secrets_store_secrets_args_doc}
/// Arguments for getSecretsStoreSecrets.
/// {@endtemplate}
/// {@macro pulumi_index_get_secrets_store_secrets_get_secrets_store_secrets_args_doc}
class const GetSecretsStoreSecretsArgs({
  required final pulumi.Input<String> accountId,

  /// Direction to sort objects.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Order secrets by values in the given field.
  /// Available values: "name", "comment", "created", "modified", "status".
  final pulumi.Input<String?>? order,

  /// Only secrets with the given scopes will be returned.
  final pulumi.Input<List<String>?>? scopes,

  /// Search secrets using a filter string, filtering across name and comment.
  final pulumi.Input<String?>? search,
  required final pulumi.Input<String> storeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'order': ?order,
      'scopes': ?scopes,
      'search': ?search,
      'storeId': storeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
      storeId: pulumi.decodeInput(map['storeId'], pulumi.decodeString),
    );
  }
}
