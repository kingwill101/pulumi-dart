// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_token_filter.dart';

/// {@template pulumi_index_get_account_token_get_account_token_args_doc}
/// Arguments for getAccountToken.
/// {@endtemplate}
/// {@macro pulumi_index_get_account_token_get_account_token_args_doc}
class const GetAccountTokenArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetAccountTokenFilter?>? filter,

  /// Token identifier tag.
  final pulumi.Input<String?>? tokenId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetAccountTokenFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'tokenId': ?tokenId,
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
        GetAccountTokenFilter.fromMap,
      ),
      tokenId: pulumi.decodeOptionalInput(map['tokenId'], pulumi.decodeString),
    );
  }
}
