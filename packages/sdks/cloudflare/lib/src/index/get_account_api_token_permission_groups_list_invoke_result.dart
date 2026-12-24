// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_api_token_permission_groups_list_result.dart';

/// Result data returned by getAccountApiTokenPermissionGroupsList.
class const GetAccountApiTokenPermissionGroupsListInvokeResult({
  /// Account identifier tag.
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filter by the name of the permission group.
  /// The value must be URL-encoded.
  final String? name,

  /// The items returned by the data source
  final List<GetAccountApiTokenPermissionGroupsListResult>? results,

  /// Filter by the scope of the permission group.
  /// The value must be URL-encoded.
  final String? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'name': ?name,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountApiTokenPermissionGroupsListResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountApiTokenPermissionGroupsListResult.fromMap,
        ),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
    );
  }
}
