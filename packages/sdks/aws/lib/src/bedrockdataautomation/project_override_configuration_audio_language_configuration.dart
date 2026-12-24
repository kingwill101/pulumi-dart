// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectOverrideConfigurationAudioLanguageConfiguration({
  /// Language of generative output. Valid values: `DEFAULT`, `EN`.
  final pulumi.Input<String?>? generativeOutputLanguage,

  /// Whether to identify multiple languages in a file.
  final pulumi.Input<bool?>? identifyMultipleLanguages,

  /// Set of languages expected in input files. Valid values: `EN`, `DE`, `ES`, `FR`, `IT`, `PT`, `JA`, `KO`, `CN`, `TW`, `HK`.
  final pulumi.Input<List<String>?>? inputLanguages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generativeOutputLanguage': ?generativeOutputLanguage,
      'identifyMultipleLanguages': ?identifyMultipleLanguages,
      'inputLanguages': ?inputLanguages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generativeOutputLanguage: pulumi.decodeOptionalInput(
        map['generativeOutputLanguage'],
        pulumi.decodeString,
      ),
      identifyMultipleLanguages: pulumi.decodeOptionalInput(
        map['identifyMultipleLanguages'],
        pulumi.decodeBool,
      ),
      inputLanguages: pulumi.decodeOptionalInput(
        map['inputLanguages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
