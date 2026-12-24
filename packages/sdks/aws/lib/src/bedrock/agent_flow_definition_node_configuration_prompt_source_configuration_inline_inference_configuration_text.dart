// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineInferenceConfigurationText({
  /// Maximum number of tokens to return in the response.
  final pulumi.Input<int?>? maxTokens,

  /// List of strings that define sequences after which the model stops generating.
  final pulumi.Input<List<String>?>? stopSequences,

  /// Controls the randomness of the response. Choose a lower value for more predictable outputs and a higher value for more surprising outputs.
  final pulumi.Input<double?>? temperature,

  /// Percentage of most-likely candidates that the model considers for the next token.
  final pulumi.Input<double?>? topP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxTokens': ?maxTokens,
      'stopSequences': ?stopSequences,
      'temperature': ?temperature,
      'topP': ?topP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      stopSequences: pulumi.decodeOptionalInput(
        map['stopSequences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      temperature: pulumi.decodeOptionalInput(
        map['temperature'],
        pulumi.decodeNumber,
      ),
      topP: pulumi.decodeOptionalInput(map['topP'], pulumi.decodeNumber),
    );
  }
}
