// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_share_recipients_get_share_recipients_args_doc}
/// Arguments for getShareRecipients.
/// {@endtemplate}
/// {@macro pulumi_index_get_share_recipients_get_share_recipients_args_doc}
class const GetShareRecipientsArgs({
  /// Account identifier.
  required final pulumi.Input<String> accountId,

  /// Include resources in the response.
  final pulumi.Input<bool?>? includeResources,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Share identifier tag.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'includeResources': ?includeResources,
      'maxItems': ?maxItems,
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
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
