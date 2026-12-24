// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssistantCustomerPolicyModelArmorConfig({
  /// Defines the failure mode for Model Armor sanitization.
  /// The supported values: 'FAIL_OPEN', 'FAIL_CLOSED'.
  final pulumi.Input<String?>? failureMode,

  /// The resource name of the Model Armor template for sanitizing assistant
  /// responses. Format:
  /// `projects/{project}/locations/{location}/templates/{template_id}`
  /// If not specified, no sanitization will be applied to the assistant
  /// response.
  required final pulumi.Input<String> responseTemplate,

  /// The resource name of the Model Armor template for sanitizing user
  /// prompts. Format:
  /// `projects/{project}/locations/{location}/templates/{template_id}`
  /// If not specified, no sanitization will be applied to the user prompt.
  required final pulumi.Input<String> userPromptTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureMode': ?failureMode,
      'responseTemplate': responseTemplate,
      'userPromptTemplate': userPromptTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureMode: pulumi.decodeOptionalInput(
        map['failureMode'],
        pulumi.decodeString,
      ),
      responseTemplate: pulumi.decodeInput(
        map['responseTemplate'],
        pulumi.decodeString,
      ),
      userPromptTemplate: pulumi.decodeInput(
        map['userPromptTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
