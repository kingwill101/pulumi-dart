// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_account_members_get_account_members_args_doc}
/// Arguments for getAccountMembers.
/// {@endtemplate}
/// {@macro pulumi_index_get_account_members_get_account_members_args_doc}
class const GetAccountMembersArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Direction to order results.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Field to order results by.
  /// Available values: "user.first*name", "user.last*name", "user.email", "status".
  final pulumi.Input<String?>? order,

  /// A member's status in the account.
  /// Available values: "accepted", "pending", "rejected".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'order': ?order,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
