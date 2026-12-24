// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsScte27SourceSettings({
  /// Language to consider when translating the image-based source to text, for a referencing WebVTT caption description.
  final pulumi.Input<String?>? ocrLanguage,

  /// PID field used with the caption selector `languageCode` field as follows. Specify PID and language: extracts captions from that PID; the language is informational. Specify PID and omit language: extracts the specified PID. Omit PID and specify language: extracts the specified language, whichever PID that happens to be. Omit PID and omit language: valid only if the source is DVB-Sub that is being passed through; all languages are passed through.
  final pulumi.Input<int?>? pid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ocrLanguage': ?ocrLanguage, 'pid': ?pid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ocrLanguage: pulumi.decodeOptionalInput(
        map['ocrLanguage'],
        pulumi.decodeString,
      ),
      pid: pulumi.decodeOptionalInput(map['pid'], pulumi.decodeInt),
    );
  }
}
