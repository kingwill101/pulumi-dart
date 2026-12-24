// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_memberships_group_membership_member_id.dart';

class const GetGroupMembershipsGroupMembership({
  /// The identifier for a group in the Identity Store.
  required final pulumi.Input<String> groupId,

  /// Identity Store ID associated with the Single Sign-On Instance.
  required final pulumi.Input<String> identityStoreId,

  /// An object containing the identifier of a group member. See `memberId` below.
  required final pulumi.Input<GetGroupMembershipsGroupMembershipMemberId>
  memberId,
  required final pulumi.Input<String> membershipId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': groupId,
      'identityStoreId': identityStoreId,
      'memberId':
          pulumi.Input.mapInputValue<
            GetGroupMembershipsGroupMembershipMemberId,
            Map<String, dynamic>
          >(memberId, (value) => value.toMap()),
      'membershipId': membershipId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      identityStoreId: pulumi.decodeInput(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      memberId: pulumi.decodeObjectInput(
        map['memberId'],
        GetGroupMembershipsGroupMembershipMemberId.fromMap,
      ),
      membershipId: pulumi.decodeInput(
        map['membershipId'],
        pulumi.decodeString,
      ),
    );
  }
}
