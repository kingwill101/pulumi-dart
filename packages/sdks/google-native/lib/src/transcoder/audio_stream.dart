// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'audio_mapping.dart';

/// Audio stream resource.
class const AudioStream({
  /// Audio bitrate in bits per second. Must be between 1 and 10,000,000.
  required final pulumi.Input<int> bitrateBps,

  /// Number of audio channels. Must be between 1 and 6. The default is 2.
  final pulumi.Input<int?>? channelCount,

  /// A list of channel names specifying layout of the audio channels. This only affects the metadata embedded in the container headers, if supported by the specified format. The default is `["fl", "fr"]`. Supported channel names: - `fl` - Front left channel - `fr` - Front right channel - `sl` - Side left channel - `sr` - Side right channel - `fc` - Front center channel - `lfe` - Low frequency
  final pulumi.Input<List<String>?>? channelLayout,

  /// The codec for this audio stream. The default is `aac`. Supported audio codecs: - `aac` - `aac-he` - `aac-he-v2` - `mp3` - `ac3` - `eac3`
  final pulumi.Input<String?>? codec,

  /// The name for this particular audio stream that will be added to the HLS/DASH manifest. Not supported in MP4 files.
  final pulumi.Input<String?>? displayName,

  /// The BCP-47 language code, such as `en-US` or `sr-Latn`. For more information, see https://www.unicode.org/reports/tr35/#Unicode_locale_identifier. Not supported in MP4 files.
  final pulumi.Input<String?>? languageCode,

  /// The mapping for the JobConfig.edit_list atoms with audio EditAtom.inputs.
  final pulumi.Input<List<AudioMapping>?>? mapping,

  /// The audio sample rate in Hertz. The default is 48000 Hertz.
  final pulumi.Input<int?>? sampleRateHertz,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitrateBps': bitrateBps,
      'channelCount': ?channelCount,
      'channelLayout': ?channelLayout,
      'codec': ?codec,
      'displayName': ?displayName,
      'languageCode': ?languageCode,
      'mapping':
          ?pulumi.Input.mapOptionalInputValue<
            List<AudioMapping>,
            List<Map<String, dynamic>>
          >(
            mapping,
            (value) =>
                pulumi.Input.encodeList<AudioMapping, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sampleRateHertz': ?sampleRateHertz,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitrateBps: pulumi.decodeInput(map['bitrateBps'], pulumi.decodeInt),
      channelCount: pulumi.decodeOptionalInput(
        map['channelCount'],
        pulumi.decodeInt,
      ),
      channelLayout: pulumi.decodeOptionalInput(
        map['channelLayout'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      codec: pulumi.decodeOptionalInput(map['codec'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      mapping: pulumi.decodeOptionalInput(
        map['mapping'],
        (value) => pulumi.decodeObjectList(value, AudioMapping.fromMap),
      ),
      sampleRateHertz: pulumi.decodeOptionalInput(
        map['sampleRateHertz'],
        pulumi.decodeInt,
      ),
    );
  }
}
