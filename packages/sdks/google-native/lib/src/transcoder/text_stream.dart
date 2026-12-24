// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'text_mapping.dart';

/// Encoding of a text stream. For example, closed captions or subtitles.
class const TextStream({
  /// The codec for this text stream. The default is `webvtt`. Supported text codecs: - `srt` - `ttml` - `cea608` - `cea708` - `webvtt`
  final pulumi.Input<String?>? codec,

  /// The name for this particular text stream that will be added to the HLS/DASH manifest. Not supported in MP4 files.
  final pulumi.Input<String?>? displayName,

  /// The BCP-47 language code, such as `en-US` or `sr-Latn`. For more information, see https://www.unicode.org/reports/tr35/#Unicode_locale_identifier. Not supported in MP4 files.
  final pulumi.Input<String?>? languageCode,

  /// The mapping for the JobConfig.edit_list atoms with text EditAtom.inputs.
  final pulumi.Input<List<TextMapping>?>? mapping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codec': ?codec,
      'displayName': ?displayName,
      'languageCode': ?languageCode,
      'mapping':
          ?pulumi.Input.mapOptionalInputValue<
            List<TextMapping>,
            List<Map<String, dynamic>>
          >(
            mapping,
            (value) =>
                pulumi.Input.encodeList<TextMapping, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        (value) => pulumi.decodeObjectList(value, TextMapping.fromMap),
      ),
    );
  }
}
