// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_membership_member_key.dart';
import 'group_membership_preferred_member_key.dart';
import 'group_membership_role.dart';

/// Input properties used for looking up and filtering GroupMembership resources.
class const GroupMembershipState({
  /// If set to true, skip group member creation if a membership with the same name already exists. Defaults to false.
  final pulumi.Input<bool?>? createIgnoreAlreadyExists,

  /// The time when the Membership was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The name of the Group to create this membership in.
  final pulumi.Input<String?>? group,

  /// (Optional, Beta)
  /// EntityKey of the member.
  /// Structure is documented below.
  final pulumi.Input<GroupMembershipMemberKey?>? memberKey,

  /// The resource name of the Membership, of the form groups/{group_id}/memberships/{membership_id}.
  final pulumi.Input<String?>? name,

  /// EntityKey of the member.
  /// Structure is documented below.
  final pulumi.Input<GroupMembershipPreferredMemberKey?>? preferredMemberKey,

  /// The MembershipRoles that apply to the Membership.
  /// Must not contain duplicate MembershipRoles with the same name.
  /// Structure is documented below.
  final pulumi.Input<List<GroupMembershipRole>?>? roles,

  /// The type of the membership.
  final pulumi.Input<String?>? type,

  /// The time when the Membership was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createIgnoreAlreadyExists': ?createIgnoreAlreadyExists,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'group': ?group,
      'memberKey':
          ?pulumi.Input.mapOptionalInputValue<
            GroupMembershipMemberKey,
            Map<String, dynamic>
          >(memberKey, (value) => value.toMap()),
      'name': ?name,
      'preferredMemberKey':
          ?pulumi.Input.mapOptionalInputValue<
            GroupMembershipPreferredMemberKey,
            Map<String, dynamic>
          >(preferredMemberKey, (value) => value.toMap()),
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupMembershipRole>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeList<
                  GroupMembershipRole,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createIgnoreAlreadyExists: pulumi.decodeOptionalInput(
        map['createIgnoreAlreadyExists'],
        pulumi.decodeBool,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      memberKey: pulumi.decodeOptionalObjectInput(
        map['memberKey'],
        GroupMembershipMemberKey.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      preferredMemberKey: pulumi.decodeOptionalObjectInput(
        map['preferredMemberKey'],
        GroupMembershipPreferredMemberKey.fromMap,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, GroupMembershipRole.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
