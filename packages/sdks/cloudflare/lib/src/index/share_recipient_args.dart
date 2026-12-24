// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_share_recipient_share_recipient_args_doc}
/// The set of arguments for ShareRecipient.
/// {@endtemplate}
/// {@macro pulumi_index_share_recipient_share_recipient_args_doc}
class const ShareRecipientArgs({
  /// Account identifier.
  required final pulumi.Input<String> accountId,

  /// Include resources in the response.
  final pulumi.Input<bool?>? includeResources,

  /// The account that will receive the share.
  final pulumi.Input<String?>? recipientAccountId,

  /// Share identifier tag.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'includeResources': ?includeResources,
      'recipientAccountId': ?recipientAccountId,
      'shareId': shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      includeResources: pulumi.decodeOptionalInput(
        map['includeResources'],
        pulumi.decodeBool,
      ),
      recipientAccountId: pulumi.decodeOptionalInput(
        map['recipientAccountId'],
        pulumi.decodeString,
      ),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
