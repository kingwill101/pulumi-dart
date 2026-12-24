// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_memberships_membership.dart';

/// Result data returned by getGroupMemberships.
class const GetGroupMembershipsResult({
  final String? group,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The list of memberships under the given group. Structure is documented below.
  final List<GetGroupMembershipsMembership>? memberships,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group,
      'id': ?id,
      'memberships': ?switch (memberships) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGroupMembershipsMembership,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptional(map['group'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      memberships: pulumi.decodeOptional(
        map['memberships'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMembershipsMembership.fromMap,
        ),
      ),
    );
  }
}
