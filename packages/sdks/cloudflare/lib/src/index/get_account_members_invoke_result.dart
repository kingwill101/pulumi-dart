// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_members_result.dart';

/// Result data returned by getAccountMembers.
class const GetAccountMembersInvokeResult({
  /// Account identifier tag.
  final String? accountId,

  /// Direction to order results.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Field to order results by.
  /// Available values: "user.first*name", "user.last*name", "user.email", "status".
  final String? order,

  /// The items returned by the data source
  final List<GetAccountMembersResult>? results,

  /// A member's status in the account.
  /// Available values: "accepted", "pending", "rejected".
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountMembersResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccountMembersResult.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
