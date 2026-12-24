// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_memberships_membership_role_expiry_detail.dart';

class const GetGroupMembershipsMembershipRole({
  /// The MembershipRole expiry details, only supported for MEMBER role.
  /// Other roles cannot be accompanied with MEMBER role having expiry.
  required final pulumi.Input<
    List<GetGroupMembershipsMembershipRoleExpiryDetail>
  >
  expiryDetails,

  /// The name of the MembershipRole. One of OWNER, MANAGER, MEMBER.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiryDetails':
          pulumi.Input.mapInputValue<
            List<GetGroupMembershipsMembershipRoleExpiryDetail>,
            List<Map<String, dynamic>>
          >(
            expiryDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMembershipsMembershipRoleExpiryDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiryDetails: pulumi.decodeInput(
        map['expiryDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMembershipsMembershipRoleExpiryDetail.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
