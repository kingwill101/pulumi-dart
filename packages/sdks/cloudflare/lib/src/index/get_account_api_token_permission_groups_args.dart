// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_account_api_token_permission_groups_get_account_api_token_permission_groups_args_doc}
/// Arguments for getAccountApiTokenPermissionGroups.
/// {@endtemplate}
/// {@macro pulumi_index_get_account_api_token_permission_groups_get_account_api_token_permission_groups_args_doc}
class const GetAccountApiTokenPermissionGroupsArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
