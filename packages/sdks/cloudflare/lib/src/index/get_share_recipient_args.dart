// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_share_recipient_get_share_recipient_args_doc}
/// Arguments for getShareRecipient.
/// {@endtemplate}
/// {@macro pulumi_index_get_share_recipient_get_share_recipient_args_doc}
class const GetShareRecipientArgs({
  /// Account identifier.
  required final pulumi.Input<String> accountId,

  /// Include resources in the response.
  final pulumi.Input<bool?>? includeResources,

  /// Share Recipient identifier tag.
  required final pulumi.Input<String> recipientId,

  /// Share identifier tag.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'includeResources': ?includeResources,
      'recipientId': recipientId,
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
      recipientId: pulumi.decodeInput(map['recipientId'], pulumi.decodeString),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
