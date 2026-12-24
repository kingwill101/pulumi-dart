// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsAudioDescriptionCodecSettingsEac3AtmosSettings({
  /// Average bitrate in bits/second.
  final pulumi.Input<double?>? bitrate,

  /// Dolby Digital Plus with Dolby Atmos coding mode.
  final pulumi.Input<String?>? codingMode,

  /// Sets the dialnorm for the output.
  final pulumi.Input<double?>? dialnorm,

  /// Dolby dynamic range compression profile.
  final pulumi.Input<String?>? drcLine,

  /// Profile for heavy Dolby dynamic range compression.
  final pulumi.Input<String?>? drcRf,

  /// Height dimensional trim.
  final pulumi.Input<double?>? heightTrim,

  /// Surround dimensional trim.
  final pulumi.Input<double?>? surroundTrim,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitrate': ?bitrate,
      'codingMode': ?codingMode,
      'dialnorm': ?dialnorm,
      'drcLine': ?drcLine,
      'drcRf': ?drcRf,
      'heightTrim': ?heightTrim,
      'surroundTrim': ?surroundTrim,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitrate: pulumi.decodeOptionalInput(map['bitrate'], pulumi.decodeNumber),
      codingMode: pulumi.decodeOptionalInput(
        map['codingMode'],
        pulumi.decodeString,
      ),
      dialnorm: pulumi.decodeOptionalInput(
        map['dialnorm'],
        pulumi.decodeNumber,
      ),
      drcLine: pulumi.decodeOptionalInput(map['drcLine'], pulumi.decodeString),
      drcRf: pulumi.decodeOptionalInput(map['drcRf'], pulumi.decodeString),
      heightTrim: pulumi.decodeOptionalInput(
        map['heightTrim'],
        pulumi.decodeNumber,
      ),
      surroundTrim: pulumi.decodeOptionalInput(
        map['surroundTrim'],
        pulumi.decodeNumber,
      ),
    );
  }
}
