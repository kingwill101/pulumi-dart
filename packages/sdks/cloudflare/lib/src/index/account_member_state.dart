// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_member_policy.dart';
import 'account_member_user.dart';

/// Input properties used for looking up and filtering AccountMember resources.
class const AccountMemberState({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// The contact email address of the user.
  final pulumi.Input<String?>? email,

  /// Array of policies associated with this member.
  final pulumi.Input<List<AccountMemberPolicy>?>? policies,

  /// Set of roles associated with this member.
  final pulumi.Input<List<String>?>? roles,

  /// Status of the member invitation. If not provided during creation, defaults to 'pending'.
  /// Changing from 'accepted' back to 'pending' will trigger a replacement of the member resource in Terraform.
  /// Available values: "accepted", "pending".
  final pulumi.Input<String?>? status,

  /// Details of the user associated to the membership.
  final pulumi.Input<AccountMemberUser?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'email': ?email,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountMemberPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  AccountMemberPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roles': ?roles,
      'status': ?status,
      'user':
          ?pulumi.Input.mapOptionalInputValue<
            AccountMemberUser,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, AccountMemberPolicy.fromMap),
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      user: pulumi.decodeOptionalObjectInput(
        map['user'],
        AccountMemberUser.fromMap,
      ),
    );
  }
}
