// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxPageKnowledgeConnectorSettingsTriggerFulfillmentAdvancedSettingsSpeechSettings({
  /// Sensitivity of the speech model that detects the end of speech. Scale from 0 to 100.
  final pulumi.Input<int?>? endpointerSensitivity,

  /// Mapping from language to Speech-to-Text model. The mapped Speech-to-Text model will be selected for requests from its corresponding language. For more information, see [Speech models](https://cloud.google.com/dialogflow/cx/docs/concept/speech-models).
  /// An object containing a list of **"key": value** pairs. Example: **{ "name": "wrench", "mass": "1.3kg", "count": "3" }**.
  final pulumi.Input<Map<String, String>?>? models,

  /// Timeout before detecting no speech.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.500s".
  final pulumi.Input<String?>? noSpeechTimeout,

  /// Use timeout based endpointing, interpreting endpointer sensitivity as seconds of timeout value.
  final pulumi.Input<bool?>? useTimeoutBasedEndpointing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointerSensitivity': ?endpointerSensitivity,
      'models': ?models,
      'noSpeechTimeout': ?noSpeechTimeout,
      'useTimeoutBasedEndpointing': ?useTimeoutBasedEndpointing,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointerSensitivity: pulumi.decodeOptionalInput(
        map['endpointerSensitivity'],
        pulumi.decodeInt,
      ),
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      noSpeechTimeout: pulumi.decodeOptionalInput(
        map['noSpeechTimeout'],
        pulumi.decodeString,
      ),
      useTimeoutBasedEndpointing: pulumi.decodeOptionalInput(
        map['useTimeoutBasedEndpointing'],
        pulumi.decodeBool,
      ),
    );
  }
}
