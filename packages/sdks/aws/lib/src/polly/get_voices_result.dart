// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_voices_voice.dart';

/// Result data returned by getVoices.
class const GetVoicesResult({
  final String? engine,

  /// Amazon Polly assigned voice ID.
  final String? id,
  final bool? includeAdditionalLanguageCodes,

  /// Language code of the voice.
  final String? languageCode,
  final String? region,

  /// List of voices with their properties. See `voices` Block below.
  final List<GetVoicesVoice>? voices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engine': ?engine,
      'id': ?id,
      'includeAdditionalLanguageCodes': ?includeAdditionalLanguageCodes,
      'languageCode': ?languageCode,
      'region': ?region,
      'voices': ?switch (voices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVoicesVoice, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeAdditionalLanguageCodes: pulumi.decodeOptional(
        map['includeAdditionalLanguageCodes'],
        pulumi.decodeBool,
      ),
      languageCode: pulumi.decodeOptional(
        map['languageCode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      voices: pulumi.decodeOptional(
        map['voices'],
        (value) => pulumi.decodeObjectList(value, GetVoicesVoice.fromMap),
      ),
    );
  }
}
