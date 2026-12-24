// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_account_api_token_permission_groups_list_get_account_api_token_permission_groups_list_args_doc}
/// Arguments for getAccountApiTokenPermissionGroupsList.
/// {@endtemplate}
/// {@macro pulumi_index_get_account_api_token_permission_groups_list_get_account_api_token_permission_groups_list_args_doc}
class const GetAccountApiTokenPermissionGroupsListArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter by the name of the permission group.
  /// The value must be URL-encoded.
  final pulumi.Input<String?>? name,

  /// Filter by the scope of the permission group.
  /// The value must be URL-encoded.
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'name': ?name,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
