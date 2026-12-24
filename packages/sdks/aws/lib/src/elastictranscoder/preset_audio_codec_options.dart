// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PresetAudioCodecOptions({
  /// The bit depth of a sample is how many bits of information are included in the audio samples. Valid values are `16` and `24`. (FLAC/PCM Only)
  final pulumi.Input<String?>? bitDepth,

  /// The order the bits of a PCM sample are stored in. The supported value is LittleEndian. (PCM Only)
  final pulumi.Input<String?>? bitOrder,

  /// If you specified AAC for Audio:Codec, choose the AAC profile for the output file.
  final pulumi.Input<String?>? profile,

  /// Whether audio samples are represented with negative and positive numbers (signed) or only positive numbers (unsigned). The supported value is Signed. (PCM Only)
  final pulumi.Input<String?>? signed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitDepth': ?bitDepth,
      'bitOrder': ?bitOrder,
      'profile': ?profile,
      'signed': ?signed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitDepth: pulumi.decodeOptionalInput(
        map['bitDepth'],
        pulumi.decodeString,
      ),
      bitOrder: pulumi.decodeOptionalInput(
        map['bitOrder'],
        pulumi.decodeString,
      ),
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
      signed: pulumi.decodeOptionalInput(map['signed'], pulumi.decodeString),
    );
  }
}
