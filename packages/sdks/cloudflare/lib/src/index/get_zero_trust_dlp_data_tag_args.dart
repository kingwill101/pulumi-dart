// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_dlp_data_tag_get_zero_trust_dlp_data_tag_args_doc}
/// Arguments for getZeroTrustDlpDataTag.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dlp_data_tag_get_zero_trust_dlp_data_tag_args_doc}
class const GetZeroTrustDlpDataTagArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> categoryId,
  required final pulumi.Input<String> tagId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'categoryId': categoryId,
      'tagId': tagId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      categoryId: pulumi.decodeInput(map['categoryId'], pulumi.decodeString),
      tagId: pulumi.decodeInput(map['tagId'], pulumi.decodeString),
    );
  }
}
