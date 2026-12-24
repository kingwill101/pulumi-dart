// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStreamCaptionLanguage.
class const GetStreamCaptionLanguageResult({
  /// Identifier.
  final String? accountId,

  /// Whether the caption was generated via AI.
  final bool? generated,

  /// A Cloudflare-generated unique identifier for a media item.
  final String? identifier,

  /// The language label displayed in the native language to users.
  final String? label,

  /// The language tag in BCP 47 format.
  final String? language,

  /// The status of a generated caption.
  /// Available values: "ready", "inprogress", "error".
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'generated': ?generated,
      'identifier': ?identifier,
      'label': ?label,
      'language': ?language,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      generated: pulumi.decodeOptional(map['generated'], pulumi.decodeBool),
      identifier: pulumi.decodeOptional(map['identifier'], pulumi.decodeString),
      label: pulumi.decodeOptional(map['label'], pulumi.decodeString),
      language: pulumi.decodeOptional(map['language'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
