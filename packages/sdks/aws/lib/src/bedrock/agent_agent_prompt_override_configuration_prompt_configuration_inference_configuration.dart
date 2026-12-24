// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentAgentPromptOverrideConfigurationPromptConfigurationInferenceConfiguration({
  /// Maximum number of tokens to allow in the generated response.
  required final pulumi.Input<int> maxLength,

  /// List of stop sequences. A stop sequence is a sequence of characters that causes the model to stop generating the response.
  required final pulumi.Input<List<String>> stopSequences,

  /// Likelihood of the model selecting higher-probability options while generating a response. A lower value makes the model more likely to choose higher-probability options, while a higher value makes the model more likely to choose lower-probability options.
  required final pulumi.Input<double> temperature,

  /// Number of top most-likely candidates, between 0 and 500, from which the model chooses the next token in the sequence.
  required final pulumi.Input<int> topK,

  /// Top percentage of the probability distribution of next tokens, between 0 and 1 (denoting 0% and 100%), from which the model chooses the next token in the sequence.
  required final pulumi.Input<double> topP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxLength': maxLength,
      'stopSequences': stopSequences,
      'temperature': temperature,
      'topK': topK,
      'topP': topP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxLength: pulumi.decodeInput(map['maxLength'], pulumi.decodeInt),
      stopSequences: pulumi.decodeInput(
        map['stopSequences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      temperature: pulumi.decodeInput(map['temperature'], pulumi.decodeNumber),
      topK: pulumi.decodeInput(map['topK'], pulumi.decodeInt),
      topP: pulumi.decodeInput(map['topP'], pulumi.decodeNumber),
    );
  }
}
