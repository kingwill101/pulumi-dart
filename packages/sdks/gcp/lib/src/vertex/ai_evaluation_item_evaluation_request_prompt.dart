// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_evaluation_item_evaluation_request_prompt_prompt_template_data.dart';
import 'ai_evaluation_item_evaluation_request_prompt_user_scenario.dart';

class const AiEvaluationItemEvaluationRequestPrompt({
  /// Represents the complete execution trace of a multi-turn conversation,
  /// which can involve single or multiple agents, as a JSON string. This
  /// serves as the input context for agent scraping.
  /// At most one of `text`, `value`, `promptTemplateData`, `agentData`, or `userScenario` can be set.
  final pulumi.Input<String?>? agentData,

  /// Prompt template data.
  /// At most one of `text`, `value`, `promptTemplateData`, `agentData`, or `userScenario` can be set.
  /// Structure is documented below.
  final pulumi.Input<
    AiEvaluationItemEvaluationRequestPromptPromptTemplateData?
  >?
  promptTemplateData,

  /// Text prompt.
  /// At most one of `text`, `value`, `promptTemplateData`, `agentData`, or `userScenario` can be set.
  final pulumi.Input<String?>? text,

  /// The generated user scenario used to drive multi-turn agent running results.
  /// At most one of `text`, `value`, `promptTemplateData`, `agentData`, or `userScenario` can be set.
  /// Structure is documented below.
  final pulumi.Input<AiEvaluationItemEvaluationRequestPromptUserScenario?>?
  userScenario,

  /// Fields and values that can be used to populate the prompt template, as a JSON string.
  /// At most one of `text`, `value`, `promptTemplateData`, `agentData`, or `userScenario` can be set.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentData': ?agentData,
      'promptTemplateData':
          ?pulumi.Input.mapOptionalInputValue<
            AiEvaluationItemEvaluationRequestPromptPromptTemplateData,
            Map<String, dynamic>
          >(promptTemplateData, (value) => value.toMap()),
      'text': ?text,
      'userScenario':
          ?pulumi.Input.mapOptionalInputValue<
            AiEvaluationItemEvaluationRequestPromptUserScenario,
            Map<String, dynamic>
          >(userScenario, (value) => value.toMap()),
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentData: pulumi.decodeOptionalInput(
        map['agentData'],
        pulumi.decodeString,
      ),
      promptTemplateData: pulumi.decodeOptionalObjectInput(
        map['promptTemplateData'],
        AiEvaluationItemEvaluationRequestPromptPromptTemplateData.fromMap,
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
      userScenario: pulumi.decodeOptionalObjectInput(
        map['userScenario'],
        AiEvaluationItemEvaluationRequestPromptUserScenario.fromMap,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
