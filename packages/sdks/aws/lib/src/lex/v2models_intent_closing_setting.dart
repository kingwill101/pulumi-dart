// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_closing_setting_closing_response.dart';
import 'v2models_intent_closing_setting_conditional.dart';
import 'v2models_intent_closing_setting_next_step.dart';

class const V2modelsIntentClosingSetting({
  /// Whether an intent's closing response is used. When this field is false, the closing response isn't sent to the user. If the active field isn't specified, the default is true.
  final pulumi.Input<bool?>? active,

  /// Configuration block for response that Amazon Lex sends to the user when the intent is complete. See `closingResponse`.
  final pulumi.Input<V2modelsIntentClosingSettingClosingResponse?>?
  closingResponse,

  /// Configuration block for list of conditional branches associated with the intent's closing response. These branches are executed when the `nextStep` attribute is set to `EvalutateConditional`. See `conditional`.
  final pulumi.Input<V2modelsIntentClosingSettingConditional?>? conditional,

  /// Next step that the bot executes after playing the intent's closing response. See `nextStep`.
  final pulumi.Input<V2modelsIntentClosingSettingNextStep?>? nextStep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'closingResponse':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentClosingSettingClosingResponse,
            Map<String, dynamic>
          >(closingResponse, (value) => value.toMap()),
      'conditional':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentClosingSettingConditional,
            Map<String, dynamic>
          >(conditional, (value) => value.toMap()),
      'nextStep':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentClosingSettingNextStep,
            Map<String, dynamic>
          >(nextStep, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      closingResponse: pulumi.decodeOptionalObjectInput(
        map['closingResponse'],
        V2modelsIntentClosingSettingClosingResponse.fromMap,
      ),
      conditional: pulumi.decodeOptionalObjectInput(
        map['conditional'],
        V2modelsIntentClosingSettingConditional.fromMap,
      ),
      nextStep: pulumi.decodeOptionalObjectInput(
        map['nextStep'],
        V2modelsIntentClosingSettingNextStep.fromMap,
      ),
    );
  }
}
