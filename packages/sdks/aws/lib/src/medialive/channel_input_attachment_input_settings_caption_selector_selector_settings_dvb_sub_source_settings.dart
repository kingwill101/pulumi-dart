// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsDvbSubSourceSettings({
  /// Language to consider when translating the image-based source to text, for a referencing WebVTT caption description.
  final pulumi.Input<String?>? ocrLanguage,

  /// PID for the source content when using DVB-Sub with Burn-In or SMPTE-TT. Unused for DVB-Sub passthrough. All DVB-Sub content is passed through, regardless of selectors.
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
