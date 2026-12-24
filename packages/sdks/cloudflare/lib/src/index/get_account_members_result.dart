// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_members_result_policy.dart';
import 'get_account_members_result_role.dart';
import 'get_account_members_result_user.dart';

class const GetAccountMembersResult({
  /// The contact email address of the user.
  required final pulumi.Input<String> email,

  /// Membership identifier tag.
  required final pulumi.Input<String> id,

  /// Access policy for the membership
  required final pulumi.Input<List<GetAccountMembersResultPolicy>> policies,

  /// Roles assigned to this Member.
  required final pulumi.Input<List<GetAccountMembersResultRole>> roles,

  /// A member's status in the account.
  /// Available values: "accepted", "pending".
  required final pulumi.Input<String> status,

  /// Details of the user associated to the membership.
  required final pulumi.Input<GetAccountMembersResultUser> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'id': id,
      'policies':
          pulumi.Input.mapInputValue<
            List<GetAccountMembersResultPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountMembersResultPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roles':
          pulumi.Input.mapInputValue<
            List<GetAccountMembersResultRole>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountMembersResultRole,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
      'user':
          pulumi.Input.mapInputValue<
            GetAccountMembersResultUser,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountMembersResultPolicy.fromMap,
        ),
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccountMembersResultRole.fromMap),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      user: pulumi.decodeObjectInput(
        map['user'],
        GetAccountMembersResultUser.fromMap,
      ),
    );
  }
}
