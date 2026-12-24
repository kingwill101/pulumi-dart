// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_initial_response_setting_code_hook_post_code_hook_specification.dart';

class const V2modelsIntentInitialResponseSettingCodeHook({
  /// Whether a dialog code hook is used when the intent is activated.
  required final pulumi.Input<bool> active,

  /// Whether a Lambda function should be invoked for the dialog.
  required final pulumi.Input<bool> enableCodeHookInvocation,

  /// Label that indicates the dialog step from which the dialog code hook is happening.
  final pulumi.Input<String?>? invocationLabel,

  /// Configuration block that contains the responses and actions that Amazon Lex takes after the Lambda function is complete. See `postCodeHookSpecification`.
  final pulumi.Input<
    V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecification?
  >?
  postCodeHookSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': active,
      'enableCodeHookInvocation': enableCodeHookInvocation,
      'invocationLabel': ?invocationLabel,
      'postCodeHookSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecification,
            Map<String, dynamic>
          >(postCodeHookSpecification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeInput(map['active'], pulumi.decodeBool),
      enableCodeHookInvocation: pulumi.decodeInput(
        map['enableCodeHookInvocation'],
        pulumi.decodeBool,
      ),
      invocationLabel: pulumi.decodeOptionalInput(
        map['invocationLabel'],
        pulumi.decodeString,
      ),
      postCodeHookSpecification: pulumi.decodeOptionalObjectInput(
        map['postCodeHookSpecification'],
        V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecification
            .fromMap,
      ),
    );
  }
}
