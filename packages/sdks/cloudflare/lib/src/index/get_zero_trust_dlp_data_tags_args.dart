// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_dlp_data_tags_get_zero_trust_dlp_data_tags_args_doc}
/// Arguments for getZeroTrustDlpDataTags.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dlp_data_tags_get_zero_trust_dlp_data_tags_args_doc}
class const GetZeroTrustDlpDataTagsArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> categoryId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'categoryId': categoryId,
      'maxItems': ?maxItems,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      categoryId: pulumi.decodeInput(map['categoryId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
    );
  }
}
