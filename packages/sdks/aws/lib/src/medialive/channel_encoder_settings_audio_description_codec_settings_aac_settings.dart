// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsAudioDescriptionCodecSettingsAacSettings({
  /// Average bitrate in bits/second.
  final pulumi.Input<double?>? bitrate,

  /// Mono, stereo, or 5.1 channel layout.
  final pulumi.Input<String?>? codingMode,

  /// Set to `broadcasterMixedAd` when input contains pre-mixed main audio and AD (narration) as a stereo pair.
  final pulumi.Input<String?>? inputType,

  /// AAC profile.
  final pulumi.Input<String?>? profile,

  /// Rate control mode.
  final pulumi.Input<String?>? rateControlMode,

  /// Sets LATM/LOAS AAC output for raw containers.
  final pulumi.Input<String?>? rawFormat,

  /// Sample rate in Hz.
  final pulumi.Input<double?>? sampleRate,

  /// Whether to use MPEG-2 AAC audio instead of MPEG-4 AAC audio for raw or MPEG-2 Transport Stream containers.
  final pulumi.Input<String?>? spec,

  /// VBR quality level. Only used if `rateControlMode` is `VBR`.
  final pulumi.Input<String?>? vbrQuality,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitrate': ?bitrate,
      'codingMode': ?codingMode,
      'inputType': ?inputType,
      'profile': ?profile,
      'rateControlMode': ?rateControlMode,
      'rawFormat': ?rawFormat,
      'sampleRate': ?sampleRate,
      'spec': ?spec,
      'vbrQuality': ?vbrQuality,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitrate: pulumi.decodeOptionalInput(map['bitrate'], pulumi.decodeNumber),
      codingMode: pulumi.decodeOptionalInput(
        map['codingMode'],
        pulumi.decodeString,
      ),
      inputType: pulumi.decodeOptionalInput(
        map['inputType'],
        pulumi.decodeString,
      ),
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
      rateControlMode: pulumi.decodeOptionalInput(
        map['rateControlMode'],
        pulumi.decodeString,
      ),
      rawFormat: pulumi.decodeOptionalInput(
        map['rawFormat'],
        pulumi.decodeString,
      ),
      sampleRate: pulumi.decodeOptionalInput(
        map['sampleRate'],
        pulumi.decodeNumber,
      ),
      spec: pulumi.decodeOptionalInput(map['spec'], pulumi.decodeString),
      vbrQuality: pulumi.decodeOptionalInput(
        map['vbrQuality'],
        pulumi.decodeString,
      ),
    );
  }
}
