// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsAudioSilenceSettings({
  /// Name of the audio selector in the input that MediaLive monitors to detect silence. Select your most important rendition. Leave blank if you did not create an audio selector in this input.
  required final pulumi.Input<String> audioSelectorName,

  /// Amount of time, in milliseconds, that the active input must be silent before automatic input failover occurs. Silence is defined as audio loss or audio quieter than -50 dBFS.
  final pulumi.Input<int?>? audioSilenceThresholdMsec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioSelectorName': audioSelectorName,
      'audioSilenceThresholdMsec': ?audioSilenceThresholdMsec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioSelectorName: pulumi.decodeInput(
        map['audioSelectorName'],
        pulumi.decodeString,
      ),
      audioSilenceThresholdMsec: pulumi.decodeOptionalInput(
        map['audioSilenceThresholdMsec'],
        pulumi.decodeInt,
      ),
    );
  }
}
