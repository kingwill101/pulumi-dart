// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generator_summarization_context_few_shot_example_output_tool_call_info_tool_call_result_error.dart';

class const GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCallResult({
  /// The name of the tool's action associated with this call.
  final pulumi.Input<String?>? action,

  /// An error produced by the tool call.
  /// Structure is documented below.
  final pulumi.Input<
    GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCallResultError?
  >?
  error,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCallResultError,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCallResultError
            .fromMap,
      ),
    );
  }
}
