// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_membership_role_expiry_detail.dart';

class const GroupMembershipRole({
  /// The MembershipRole expiry details, only supported for MEMBER role.
  /// Other roles cannot be accompanied with MEMBER role having expiry.
  /// Structure is documented below.
  final pulumi.Input<GroupMembershipRoleExpiryDetail?>? expiryDetail,

  /// The name of the MembershipRole. Must be one of OWNER, MANAGER, MEMBER.
  /// Possible values are: `OWNER`, `MANAGER`, `MEMBER`.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiryDetail':
          ?pulumi.Input.mapOptionalInputValue<
            GroupMembershipRoleExpiryDetail,
            Map<String, dynamic>
          >(expiryDetail, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiryDetail: pulumi.decodeOptionalObjectInput(
        map['expiryDetail'],
        GroupMembershipRoleExpiryDetail.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
