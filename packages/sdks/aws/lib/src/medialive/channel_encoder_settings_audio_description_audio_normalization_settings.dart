// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsAudioDescriptionAudioNormalizationSettings({
  /// Audio normalization algorithm to use. `itu17701` conforms to the CALM Act specification; `itu17702` conforms to the EBU R-128 specification.
  final pulumi.Input<String?>? algorithm,

  /// Algorithm control for the audio description.
  final pulumi.Input<String?>? algorithmControl,

  /// Target LKFS (loudness) to adjust volume to.
  final pulumi.Input<double?>? targetLkfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'algorithmControl': ?algorithmControl,
      'targetLkfs': ?targetLkfs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptionalInput(
        map['algorithm'],
        pulumi.decodeString,
      ),
      algorithmControl: pulumi.decodeOptionalInput(
        map['algorithmControl'],
        pulumi.decodeString,
      ),
      targetLkfs: pulumi.decodeOptionalInput(
        map['targetLkfs'],
        pulumi.decodeNumber,
      ),
    );
  }
}
