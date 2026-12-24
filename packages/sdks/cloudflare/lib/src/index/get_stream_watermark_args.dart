// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_stream_watermark_get_stream_watermark_args_doc}
/// Arguments for getStreamWatermark.
/// {@endtemplate}
/// {@macro pulumi_index_get_stream_watermark_get_stream_watermark_args_doc}
class const GetStreamWatermarkArgs({
  /// The account identifier tag.
  required final pulumi.Input<String> accountId,

  /// The unique identifier for a watermark profile.
  required final pulumi.Input<String> identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'identifier': identifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
    );
  }
}
