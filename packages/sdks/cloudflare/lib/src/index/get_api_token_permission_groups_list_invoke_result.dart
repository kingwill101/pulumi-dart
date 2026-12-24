// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_token_permission_groups_list_result.dart';

/// Result data returned by getApiTokenPermissionGroupsList.
class const GetApiTokenPermissionGroupsListInvokeResult({
  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filter by the name of the permission group.
  /// The value must be URL-encoded.
  final String? name,

  /// The items returned by the data source
  final List<GetApiTokenPermissionGroupsListResult>? results,

  /// Filter by the scope of the permission group.
  /// The value must be URL-encoded.
  final String? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxItems': ?maxItems,
      'name': ?name,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApiTokenPermissionGroupsListResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApiTokenPermissionGroupsListResult.fromMap,
        ),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
    );
  }
}
