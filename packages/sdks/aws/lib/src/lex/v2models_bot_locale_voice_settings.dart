// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsBotLocaleVoiceSettings({
  /// Indicates the type of Amazon Polly voice that Amazon Lex should use for voice interaction with the user. Valid values are `standard` and `neural`. If not specified, the default is `standard`.
  final pulumi.Input<String?>? engine,

  /// Identifier of the Amazon Polly voice to use.
  required final pulumi.Input<String> voiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'engine': ?engine, 'voiceId': voiceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      voiceId: pulumi.decodeInput(map['voiceId'], pulumi.decodeString),
    );
  }
}
