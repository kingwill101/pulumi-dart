// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsAudioDescriptionCodecSettingsMp2Settings({
  /// Average bitrate in bits/second.
  final pulumi.Input<double?>? bitrate,

  /// MPEG-2 coding mode.
  final pulumi.Input<String?>? codingMode,

  /// Sample rate in Hz.
  final pulumi.Input<double?>? sampleRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitrate': ?bitrate,
      'codingMode': ?codingMode,
      'sampleRate': ?sampleRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitrate: pulumi.decodeOptionalInput(map['bitrate'], pulumi.decodeNumber),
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
