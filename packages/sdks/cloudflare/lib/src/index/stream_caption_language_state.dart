// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StreamCaptionLanguage resources.
class const StreamCaptionLanguageState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The WebVTT file containing the caption or subtitle content.
  final pulumi.Input<String?>? file,

  /// Whether the caption was generated via AI.
  final pulumi.Input<bool?>? generated,

  /// A Cloudflare-generated unique identifier for a media item.
  final pulumi.Input<String?>? identifier,

  /// The language label displayed in the native language to users.
  final pulumi.Input<String?>? label,

  /// The language tag in BCP 47 format.
  final pulumi.Input<String?>? language,

  /// The status of a generated caption.
  /// Available values: "ready", "inprogress", "error".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'file': ?file,
      'generated': ?generated,
      'identifier': ?identifier,
      'label': ?label,
      'language': ?language,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      generated: pulumi.decodeOptionalInput(
        map['generated'],
        pulumi.decodeBool,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
