// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettingsNielsenCbetSettings({
  /// CBET check digits to use for the watermark.
  required final pulumi.Input<String> cbetCheckDigitString,

  /// Method of CBET insertion mode when prior encoding is detected on the same layer.
  required final pulumi.Input<String> cbetStepaside,

  /// CBET source ID to use in the watermark.
  required final pulumi.Input<String> csid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cbetCheckDigitString': cbetCheckDigitString,
      'cbetStepaside': cbetStepaside,
      'csid': csid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cbetCheckDigitString: pulumi.decodeInput(
        map['cbetCheckDigitString'],
        pulumi.decodeString,
      ),
      cbetStepaside: pulumi.decodeInput(
        map['cbetStepaside'],
        pulumi.decodeString,
      ),
      csid: pulumi.decodeInput(map['csid'], pulumi.decodeString),
    );
  }
}
