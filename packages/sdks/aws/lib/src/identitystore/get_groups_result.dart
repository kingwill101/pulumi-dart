// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_groups_group.dart';

/// Result data returned by getGroups.
class const GetGroupsResult({
  /// List of Identity Store Groups
  final List<GetGroupsGroup>? groups,
  final String? identityStoreId,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groups': ?switch (groups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGroupsGroup, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'identityStoreId': ?identityStoreId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeOptional(
        map['groups'],
        (value) => pulumi.decodeObjectList(value, GetGroupsGroup.fromMap),
      ),
      identityStoreId: pulumi.decodeOptional(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
