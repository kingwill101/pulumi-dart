// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_code_callback_after_agent_callback.dart';
import 'guardrail_code_callback_after_model_callback.dart';
import 'guardrail_code_callback_before_agent_callback.dart';
import 'guardrail_code_callback_before_model_callback.dart';

class const GuardrailCodeCallback({
  /// A callback defines the custom logic to be executed at various stages of
  /// agent interaction.
  /// Structure is documented below.
  final pulumi.Input<GuardrailCodeCallbackAfterAgentCallback?>?
  afterAgentCallback,

  /// A callback defines the custom logic to be executed at various stages of
  /// agent interaction.
  /// Structure is documented below.
  final pulumi.Input<GuardrailCodeCallbackAfterModelCallback?>?
  afterModelCallback,

  /// A callback defines the custom logic to be executed at various stages of
  /// agent interaction.
  /// Structure is documented below.
  final pulumi.Input<GuardrailCodeCallbackBeforeAgentCallback?>?
  beforeAgentCallback,

  /// A callback defines the custom logic to be executed at various stages of
  /// agent interaction.
  /// Structure is documented below.
  final pulumi.Input<GuardrailCodeCallbackBeforeModelCallback?>?
  beforeModelCallback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'afterAgentCallback':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailCodeCallbackAfterAgentCallback,
            Map<String, dynamic>
          >(afterAgentCallback, (value) => value.toMap()),
      'afterModelCallback':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailCodeCallbackAfterModelCallback,
            Map<String, dynamic>
          >(afterModelCallback, (value) => value.toMap()),
      'beforeAgentCallback':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailCodeCallbackBeforeAgentCallback,
            Map<String, dynamic>
          >(beforeAgentCallback, (value) => value.toMap()),
      'beforeModelCallback':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailCodeCallbackBeforeModelCallback,
            Map<String, dynamic>
          >(beforeModelCallback, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      afterAgentCallback: pulumi.decodeOptionalObjectInput(
        map['afterAgentCallback'],
        GuardrailCodeCallbackAfterAgentCallback.fromMap,
      ),
      afterModelCallback: pulumi.decodeOptionalObjectInput(
        map['afterModelCallback'],
        GuardrailCodeCallbackAfterModelCallback.fromMap,
      ),
      beforeAgentCallback: pulumi.decodeOptionalObjectInput(
        map['beforeAgentCallback'],
        GuardrailCodeCallbackBeforeAgentCallback.fromMap,
      ),
      beforeModelCallback: pulumi.decodeOptionalObjectInput(
        map['beforeModelCallback'],
        GuardrailCodeCallbackBeforeModelCallback.fromMap,
      ),
    );
  }
}
