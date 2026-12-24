// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsAudioDescriptionCodecSettingsAc3Settings({
  /// Average bitrate in bits/second.
  final pulumi.Input<double?>? bitrate,

  /// Bitstream mode (bsmod) for the emitted AC-3 stream.
  final pulumi.Input<String?>? bitstreamMode,

  /// Dolby Digital coding mode.
  final pulumi.Input<String?>? codingMode,

  /// Sets the dialnorm of the output.
  final pulumi.Input<int?>? dialnorm,

  /// When set to `filmStandard`, adds dynamic range compression signaling to the output bitstream as defined in the Dolby Digital specification.
  final pulumi.Input<String?>? drcProfile,

  /// When set to `enabled`, applies a 120Hz lowpass filter to the LFE channel prior to encoding.
  final pulumi.Input<String?>? lfeFilter,

  /// Metadata control.
  final pulumi.Input<String?>? metadataControl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitrate': ?bitrate,
      'bitstreamMode': ?bitstreamMode,
      'codingMode': ?codingMode,
      'dialnorm': ?dialnorm,
      'drcProfile': ?drcProfile,
      'lfeFilter': ?lfeFilter,
      'metadataControl': ?metadataControl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitrate: pulumi.decodeOptionalInput(map['bitrate'], pulumi.decodeNumber),
      bitstreamMode: pulumi.decodeOptionalInput(
        map['bitstreamMode'],
        pulumi.decodeString,
      ),
      codingMode: pulumi.decodeOptionalInput(
        map['codingMode'],
        pulumi.decodeString,
      ),
      dialnorm: pulumi.decodeOptionalInput(map['dialnorm'], pulumi.decodeInt),
      drcProfile: pulumi.decodeOptionalInput(
        map['drcProfile'],
        pulumi.decodeString,
      ),
      lfeFilter: pulumi.decodeOptionalInput(
        map['lfeFilter'],
        pulumi.decodeString,
      ),
      metadataControl: pulumi.decodeOptionalInput(
        map['metadataControl'],
        pulumi.decodeString,
      ),
    );
  }
}
