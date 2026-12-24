// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsAudioDescriptionCodecSettingsWavSettings({
  /// Bits per sample.
  final pulumi.Input<double?>? bitDepth,

  /// WAV coding mode.
  final pulumi.Input<String?>? codingMode,

  /// Sample rate in Hz.
  final pulumi.Input<double?>? sampleRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitDepth': ?bitDepth,
      'codingMode': ?codingMode,
      'sampleRate': ?sampleRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitDepth: pulumi.decodeOptionalInput(
        map['bitDepth'],
        pulumi.decodeNumber,
      ),
      codingMode: pulumi.decodeOptionalInput(
        map['codingMode'],
        pulumi.decodeString,
      ),
      sampleRate: pulumi.decodeOptionalInput(
        map['sampleRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
