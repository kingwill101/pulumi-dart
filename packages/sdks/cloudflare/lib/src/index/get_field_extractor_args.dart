// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_field_extractor_get_field_extractor_args_doc}
/// Arguments for getFieldExtractor.
/// {@endtemplate}
/// {@macro pulumi_index_get_field_extractor_get_field_extractor_args_doc}
class const GetFieldExtractorArgs({
  /// Cloudflare account ID.
  required final pulumi.Input<String> accountId,

  /// Extractor type.
  required final pulumi.Input<String> extractor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'extractor': extractor};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      extractor: pulumi.decodeInput(map['extractor'], pulumi.decodeString),
    );
  }
}
