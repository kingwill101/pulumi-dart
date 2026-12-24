// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolDataStoreToolModalityConfigSummarizationConfigModelSettings({
  /// The LLM model that the agent should use.
  /// If not set, the agent will inherit the model from its parent agent.
  final pulumi.Input<String?>? model,

  /// If set, this temperature will be used for the LLM model. Temperature
  /// controls the randomness of the model's responses. Lower temperatures
  /// produce responses that are more predictable. Higher temperatures produce
  /// responses that are more creative.
  final pulumi.Input<double?>? temperature,

  /// The thinking level of the model.
  /// Possible values:
  /// DEFAULT
  /// LOW
  /// MEDIUM
  /// HIGH
  /// Possible values are: `DEFAULT`, `LOW`, `MEDIUM`, `HIGH`.
  final pulumi.Input<String?>? thinkingLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'model': ?model,
      'temperature': ?temperature,
      'thinkingLevel': ?thinkingLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      temperature: pulumi.decodeOptionalInput(
        map['temperature'],
        pulumi.decodeNumber,
      ),
      thinkingLevel: pulumi.decodeOptionalInput(
        map['thinkingLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
