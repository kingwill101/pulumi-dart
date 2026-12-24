// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_stream_caption_language_stream_caption_language_args_doc}
/// The set of arguments for StreamCaptionLanguage.
/// {@endtemplate}
/// {@macro pulumi_index_stream_caption_language_stream_caption_language_args_doc}
class const StreamCaptionLanguageArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// The WebVTT file containing the caption or subtitle content.
  final pulumi.Input<String?>? file,

  /// A Cloudflare-generated unique identifier for a media item.
  required final pulumi.Input<String> identifier,

  /// The language tag in BCP 47 format.
  required final pulumi.Input<String> language,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'file': ?file,
      'identifier': identifier,
      'language': language,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      language: pulumi.decodeInput(map['language'], pulumi.decodeString),
    );
  }
}
