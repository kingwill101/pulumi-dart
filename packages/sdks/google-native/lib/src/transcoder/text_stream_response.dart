// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'text_mapping_response.dart';

/// Encoding of a text stream. For example, closed captions or subtitles.
class const TextStreamResponse({
  /// The codec for this text stream. The default is `webvtt`. Supported text codecs: - `srt` - `ttml` - `cea608` - `cea708` - `webvtt`
  required final pulumi.Input<String> codec,

  /// The name for this particular text stream that will be added to the HLS/DASH manifest. Not supported in MP4 files.
  required final pulumi.Input<String> displayName,

  /// The BCP-47 language code, such as `en-US` or `sr-Latn`. For more information, see https://www.unicode.org/reports/tr35/#Unicode_locale_identifier. Not supported in MP4 files.
  required final pulumi.Input<String> languageCode,

  /// The mapping for the JobConfig.edit_list atoms with text EditAtom.inputs.
  required final pulumi.Input<List<TextMappingResponse>> mapping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codec': codec,
      'displayName': displayName,
      'languageCode': languageCode,
      'mapping':
          pulumi.Input.mapInputValue<
            List<TextMappingResponse>,
            List<Map<String, dynamic>>
          >(
            mapping,
            (value) =>
                pulumi.Input.encodeList<
                  TextMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codec: pulumi.decodeInput(map['codec'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      mapping: pulumi.decodeInput(
        map['mapping'],
        (value) => pulumi.decodeObjectList(value, TextMappingResponse.fromMap),
      ),
    );
  }
}
