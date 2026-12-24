// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_stream_download_stream_download_args_doc}
/// The set of arguments for StreamDownload.
/// {@endtemplate}
/// {@macro pulumi_index_stream_download_stream_download_args_doc}
class const StreamDownloadArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// A Cloudflare-generated unique identifier for a media item.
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
