// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_groups_result.dart';

/// Result data returned by getUserGroups.
class const GetUserGroupsInvokeResult({
  /// Account identifier tag.
  final String? accountId,

  /// The sort order of returned user groups by name (ascending or descending).
  /// Available values: "asc", "desc".
  final String? direction,

  /// A string used for searching for user groups containing that substring.
  final String? fuzzyName,

  /// ID of the user group to be fetched.
  final String? id,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Name of the user group to be fetched.
  final String? name,

  /// The items returned by the data source
  final List<GetUserGroupsResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'fuzzyName': ?fuzzyName,
      'id': ?id,
      'maxItems': ?maxItems,
      'name': ?name,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserGroupsResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      fuzzyName: pulumi.decodeOptional(map['fuzzyName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetUserGroupsResult.fromMap),
      ),
    );
  }
}
