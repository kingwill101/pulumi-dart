// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsAudioDescriptionCodecSettingsEac3Settings({
  /// Attenuation control.
  final pulumi.Input<String?>? attenuationControl,

  /// Average bitrate in bits/second.
  final pulumi.Input<double?>? bitrate,

  /// Bitstream mode (bsmod) for the emitted AC-3 stream.
  final pulumi.Input<String?>? bitstreamMode,

  /// Dolby Digital Plus coding mode.
  final pulumi.Input<String?>? codingMode,

  /// Whether to activate a DC filter for the channels.
  final pulumi.Input<String?>? dcFilter,

  /// Sets the dialnorm for the output.
  final pulumi.Input<int?>? dialnorm,

  /// Sets the Dolby dynamic range compression profile.
  final pulumi.Input<String?>? drcLine,

  /// Profile for heavy Dolby dynamic range compression.
  final pulumi.Input<String?>? drcRf,

  /// When set to `lfe`, the EAC3 output contains an LFE channel.
  final pulumi.Input<String?>? lfeControl,

  /// When set to `enabled`, applies a 120Hz lowpass filter to the LFE channel prior to encoding.
  final pulumi.Input<String?>? lfeFilter,

  /// Left total/right total center mix level.
  final pulumi.Input<double?>? loRoCenterMixLevel,

  /// Left total/right total surround mix level.
  final pulumi.Input<double?>? loRoSurroundMixLevel,

  /// Left only/right only center mix level.
  final pulumi.Input<double?>? ltRtCenterMixLevel,

  /// Left only/right only surround mix level.
  final pulumi.Input<double?>? ltRtSurroundMixLevel,

  /// Metadata control.
  final pulumi.Input<String?>? metadataControl,

  /// When set to `whenPossible`, input DD+ audio is passed through if present.
  final pulumi.Input<String?>? passthroughControl,

  /// Whether to invert the phase of the surround channels.
  final pulumi.Input<String?>? phaseControl,

  /// Stereo downmix preference.
  final pulumi.Input<String?>? stereoDownmix,

  /// Whether to encode the stream as Dolby Digital EX.
  final pulumi.Input<String?>? surroundExMode,

  /// Whether to encode the stream as a surround sound stream.
  final pulumi.Input<String?>? surroundMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attenuationControl': ?attenuationControl,
      'bitrate': ?bitrate,
      'bitstreamMode': ?bitstreamMode,
      'codingMode': ?codingMode,
      'dcFilter': ?dcFilter,
      'dialnorm': ?dialnorm,
      'drcLine': ?drcLine,
      'drcRf': ?drcRf,
      'lfeControl': ?lfeControl,
      'lfeFilter': ?lfeFilter,
      'loRoCenterMixLevel': ?loRoCenterMixLevel,
      'loRoSurroundMixLevel': ?loRoSurroundMixLevel,
      'ltRtCenterMixLevel': ?ltRtCenterMixLevel,
      'ltRtSurroundMixLevel': ?ltRtSurroundMixLevel,
      'metadataControl': ?metadataControl,
      'passthroughControl': ?passthroughControl,
      'phaseControl': ?phaseControl,
      'stereoDownmix': ?stereoDownmix,
      'surroundExMode': ?surroundExMode,
      'surroundMode': ?surroundMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attenuationControl: pulumi.decodeOptionalInput(
        map['attenuationControl'],
        pulumi.decodeString,
      ),
      bitrate: pulumi.decodeOptionalInput(map['bitrate'], pulumi.decodeNumber),
      bitstreamMode: pulumi.decodeOptionalInput(
        map['bitstreamMode'],
        pulumi.decodeString,
      ),
      codingMode: pulumi.decodeOptionalInput(
        map['codingMode'],
        pulumi.decodeString,
      ),
      dcFilter: pulumi.decodeOptionalInput(
        map['dcFilter'],
        pulumi.decodeString,
      ),
      dialnorm: pulumi.decodeOptionalInput(map['dialnorm'], pulumi.decodeInt),
      drcLine: pulumi.decodeOptionalInput(map['drcLine'], pulumi.decodeString),
      drcRf: pulumi.decodeOptionalInput(map['drcRf'], pulumi.decodeString),
      lfeControl: pulumi.decodeOptionalInput(
        map['lfeControl'],
        pulumi.decodeString,
      ),
      lfeFilter: pulumi.decodeOptionalInput(
        map['lfeFilter'],
        pulumi.decodeString,
      ),
      loRoCenterMixLevel: pulumi.decodeOptionalInput(
        map['loRoCenterMixLevel'],
        pulumi.decodeNumber,
      ),
      loRoSurroundMixLevel: pulumi.decodeOptionalInput(
        map['loRoSurroundMixLevel'],
        pulumi.decodeNumber,
      ),
      ltRtCenterMixLevel: pulumi.decodeOptionalInput(
        map['ltRtCenterMixLevel'],
        pulumi.decodeNumber,
      ),
      ltRtSurroundMixLevel: pulumi.decodeOptionalInput(
        map['ltRtSurroundMixLevel'],
        pulumi.decodeNumber,
      ),
      metadataControl: pulumi.decodeOptionalInput(
        map['metadataControl'],
        pulumi.decodeString,
      ),
      passthroughControl: pulumi.decodeOptionalInput(
        map['passthroughControl'],
        pulumi.decodeString,
      ),
      phaseControl: pulumi.decodeOptionalInput(
        map['phaseControl'],
        pulumi.decodeString,
      ),
      stereoDownmix: pulumi.decodeOptionalInput(
        map['stereoDownmix'],
        pulumi.decodeString,
      ),
      surroundExMode: pulumi.decodeOptionalInput(
        map['surroundExMode'],
        pulumi.decodeString,
      ),
      surroundMode: pulumi.decodeOptionalInput(
        map['surroundMode'],
        pulumi.decodeString,
      ),
    );
  }
}
