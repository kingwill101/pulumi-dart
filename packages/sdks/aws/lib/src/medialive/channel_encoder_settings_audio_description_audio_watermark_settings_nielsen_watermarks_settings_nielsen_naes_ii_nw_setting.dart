// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettingsNielsenNaesIiNwSetting({
  /// Check digit string for the watermark.
  required final pulumi.Input<String> checkDigitString,

  /// Nielsen source ID to include in the watermark.
  required final pulumi.Input<double> sid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'checkDigitString': checkDigitString, 'sid': sid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkDigitString: pulumi.decodeInput(
        map['checkDigitString'],
        pulumi.decodeString,
      ),
      sid: pulumi.decodeInput(map['sid'], pulumi.decodeNumber),
    );
  }
}
