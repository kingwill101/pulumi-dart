// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_permission_groups_result.dart';

/// Result data returned by getAccountPermissionGroups.
class const GetAccountPermissionGroupsInvokeResult({
  /// Account identifier tag.
  final String? accountId,

  /// ID of the permission group to be fetched.
  final String? id,

  /// Label of the permission group to be fetched.
  final String? label,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Name of the permission group to be fetched.
  final String? name,

  /// The items returned by the data source
  final List<GetAccountPermissionGroupsResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'label': ?label,
      'maxItems': ?maxItems,
      'name': ?name,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountPermissionGroupsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      label: pulumi.decodeOptional(map['label'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountPermissionGroupsResult.fromMap,
        ),
      ),
    );
  }
}
