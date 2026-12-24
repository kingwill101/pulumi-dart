// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_voices_voice.dart';

/// {@template pulumi_polly_get_voices_get_voices_args_doc}
/// Arguments for getVoices.
/// {@endtemplate}
/// {@macro pulumi_polly_get_voices_get_voices_args_doc}
class const GetVoicesArgs({
  /// Engine used by Amazon Polly when processing input text for speech synthesis. Valid values are `standard`, `neural`, and `long-form`.
  final pulumi.Input<String?>? engine,

  /// Whether to return any bilingual voices that use the specified language as an additional language.
  final pulumi.Input<bool?>? includeAdditionalLanguageCodes,

  /// Language identification tag for filtering the list of voices returned. If not specified, all available voices are returned.
  final pulumi.Input<String?>? languageCode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of voices with their properties. See `voices` Block below.
  final pulumi.Input<List<GetVoicesVoice>?>? voices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engine': ?engine,
      'includeAdditionalLanguageCodes': ?includeAdditionalLanguageCodes,
      'languageCode': ?languageCode,
      'region': ?region,
      'voices':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetVoicesVoice>,
            List<Map<String, dynamic>>
          >(
            voices,
            (value) =>
                pulumi.Input.encodeList<GetVoicesVoice, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      includeAdditionalLanguageCodes: pulumi.decodeOptionalInput(
        map['includeAdditionalLanguageCodes'],
        pulumi.decodeBool,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      voices: pulumi.decodeOptionalInput(
        map['voices'],
        (value) => pulumi.decodeObjectList(value, GetVoicesVoice.fromMap),
      ),
    );
  }
}
