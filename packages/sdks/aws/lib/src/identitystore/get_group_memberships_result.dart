// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_memberships_group_membership.dart';

/// Result data returned by getGroupMemberships.
class const GetGroupMembershipsResult({
  /// Group identifier.
  final String? groupId,

  /// A list of group membership objects. See `groupMemberships` below.
  final List<GetGroupMembershipsGroupMembership>? groupMemberships,

  /// Identity store identifier.
  final String? identityStoreId,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': ?groupId,
      'groupMemberships': ?switch (groupMemberships) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGroupMembershipsGroupMembership,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'identityStoreId': ?identityStoreId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeOptional(map['groupId'], pulumi.decodeString),
      groupMemberships: pulumi.decodeOptional(
        map['groupMemberships'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMembershipsGroupMembership.fromMap,
        ),
      ),
      identityStoreId: pulumi.decodeOptional(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
