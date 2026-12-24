// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_memberships_membership_member_key.dart';
import 'get_group_memberships_membership_preferred_member_key.dart';
import 'get_group_memberships_membership_role.dart';

class const GetGroupMembershipsMembership({
  /// If set to true, skip group member creation if a membership with the same name already exists. Defaults to false.
  required final pulumi.Input<bool> createIgnoreAlreadyExists,

  /// The time when the Membership was created.
  required final pulumi.Input<String> createTime,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// The parent Group resource under which to lookup the Membership names. Must be of the form groups/{group_id}.
  required final pulumi.Input<String> group,

  /// EntityKey of the member.  Structure is documented below.
  required final pulumi.Input<List<GetGroupMembershipsMembershipMemberKey>>
  memberKeys,

  /// The name of the MembershipRole. One of OWNER, MANAGER, MEMBER.
  required final pulumi.Input<String> name,

  /// EntityKey of the member.  Structure is documented below.
  required final pulumi.Input<
    List<GetGroupMembershipsMembershipPreferredMemberKey>
  >
  preferredMemberKeys,

  /// The MembershipRoles that apply to the Membership. Structure is documented below.
  required final pulumi.Input<List<GetGroupMembershipsMembershipRole>> roles,

  /// The type of the membership.
  required final pulumi.Input<String> type,

  /// The time when the Membership was last updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createIgnoreAlreadyExists': createIgnoreAlreadyExists,
      'createTime': createTime,
      'deletionPolicy': deletionPolicy,
      'group': group,
      'memberKeys':
          pulumi.Input.mapInputValue<
            List<GetGroupMembershipsMembershipMemberKey>,
            List<Map<String, dynamic>>
          >(
            memberKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMembershipsMembershipMemberKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'preferredMemberKeys':
          pulumi.Input.mapInputValue<
            List<GetGroupMembershipsMembershipPreferredMemberKey>,
            List<Map<String, dynamic>>
          >(
            preferredMemberKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMembershipsMembershipPreferredMemberKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roles':
          pulumi.Input.mapInputValue<
            List<GetGroupMembershipsMembershipRole>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMembershipsMembershipRole,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createIgnoreAlreadyExists: pulumi.decodeInput(
        map['createIgnoreAlreadyExists'],
        pulumi.decodeBool,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeInput(map['group'], pulumi.decodeString),
      memberKeys: pulumi.decodeInput(
        map['memberKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMembershipsMembershipMemberKey.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      preferredMemberKeys: pulumi.decodeInput(
        map['preferredMemberKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMembershipsMembershipPreferredMemberKey.fromMap,
        ),
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMembershipsMembershipRole.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
