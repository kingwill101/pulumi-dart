// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_member_filter.dart';
import 'get_account_member_policy.dart';
import 'get_account_member_role.dart';
import 'get_account_member_user.dart';

/// Result data returned by getAccountMember.
class const GetAccountMemberResult({
  /// Account identifier tag.
  final String? accountId,

  /// The contact email address of the user.
  final String? email,
  final GetAccountMemberFilter? filter,

  /// Membership identifier tag.
  final String? id,

  /// Membership identifier tag.
  final String? memberId,

  /// Access policy for the membership
  final List<GetAccountMemberPolicy>? policies,

  /// Roles assigned to this Member.
  final List<GetAccountMemberRole>? roles,

  /// A member's status in the account.
  /// Available values: "accepted", "pending".
  final String? status,

  /// Details of the user associated to the membership.
  final GetAccountMemberUser? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'email': ?email,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'memberId': ?memberId,
      'policies': ?switch (policies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountMemberPolicy, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'roles': ?switch (roles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountMemberRole, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'status': ?status,
      'user': ?user?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetAccountMemberFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      memberId: pulumi.decodeOptional(map['memberId'], pulumi.decodeString),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccountMemberPolicy.fromMap),
      ),
      roles: pulumi.decodeOptional(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, GetAccountMemberRole.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      user: pulumi.decodeNullableObject(
        map['user'],
        GetAccountMemberUser.fromMap,
      ),
    );
  }
}
