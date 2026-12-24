// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_member_filter.dart';

/// {@template pulumi_index_get_account_member_get_account_member_args_doc}
/// Arguments for getAccountMember.
/// {@endtemplate}
/// {@macro pulumi_index_get_account_member_get_account_member_args_doc}
class const GetAccountMemberArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetAccountMemberFilter?>? filter,

  /// Membership identifier tag.
  final pulumi.Input<String?>? memberId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetAccountMemberFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'memberId': ?memberId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetAccountMemberFilter.fromMap,
      ),
      memberId: pulumi.decodeOptionalInput(
        map['memberId'],
        pulumi.decodeString,
      ),
    );
  }
}
