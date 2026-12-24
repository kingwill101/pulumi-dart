// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_stream_caption_language_get_stream_caption_language_args_doc}
/// Arguments for getStreamCaptionLanguage.
/// {@endtemplate}
/// {@macro pulumi_index_get_stream_caption_language_get_stream_caption_language_args_doc}
class const GetStreamCaptionLanguageArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// A Cloudflare-generated unique identifier for a media item.
  required final pulumi.Input<String> identifier,

  /// The language tag in BCP 47 format.
  required final pulumi.Input<String> language,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'identifier': identifier,
      'language': language,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      language: pulumi.decodeInput(map['language'], pulumi.decodeString),
    );
  }
}
