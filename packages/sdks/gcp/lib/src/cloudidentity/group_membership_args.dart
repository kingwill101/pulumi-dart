// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_membership_member_key.dart';
import 'group_membership_preferred_member_key.dart';
import 'group_membership_role.dart';

/// {@template pulumi_cloudidentity_group_membership_group_membership_args_doc}
/// The set of arguments for GroupMembership.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_group_membership_group_membership_args_doc}
class const GroupMembershipArgs({
  /// If set to true, skip group member creation if a membership with the same name already exists. Defaults to false.
  final pulumi.Input<bool?>? createIgnoreAlreadyExists,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The name of the Group to create this membership in.
  required final pulumi.Input<String> group,

  /// (Optional, Beta)
  /// EntityKey of the member.
  /// Structure is documented below.
  final pulumi.Input<GroupMembershipMemberKey?>? memberKey,

  /// EntityKey of the member.
  /// Structure is documented below.
  final pulumi.Input<GroupMembershipPreferredMemberKey?>? preferredMemberKey,

  /// The MembershipRoles that apply to the Membership.
  /// Must not contain duplicate MembershipRoles with the same name.
  /// Structure is documented below.
  required final pulumi.Input<List<GroupMembershipRole>> roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createIgnoreAlreadyExists': ?createIgnoreAlreadyExists,
      'deletionPolicy': ?deletionPolicy,
      'group': group,
      'memberKey':
          ?pulumi.Input.mapOptionalInputValue<
            GroupMembershipMemberKey,
            Map<String, dynamic>
          >(memberKey, (value) => value.toMap()),
      'preferredMemberKey':
          ?pulumi.Input.mapOptionalInputValue<
            GroupMembershipPreferredMemberKey,
            Map<String, dynamic>
          >(preferredMemberKey, (value) => value.toMap()),
      'roles':
          pulumi.Input.mapInputValue<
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createIgnoreAlreadyExists: pulumi.decodeOptionalInput(
        map['createIgnoreAlreadyExists'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeInput(map['group'], pulumi.decodeString),
      memberKey: pulumi.decodeOptionalObjectInput(
        map['memberKey'],
        GroupMembershipMemberKey.fromMap,
      ),
      preferredMemberKey: pulumi.decodeOptionalObjectInput(
        map['preferredMemberKey'],
        GroupMembershipPreferredMemberKey.fromMap,
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, GroupMembershipRole.fromMap),
      ),
    );
  }
}
