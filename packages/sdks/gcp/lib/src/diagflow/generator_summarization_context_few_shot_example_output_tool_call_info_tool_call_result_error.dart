// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCallResultError({
  /// The error message of the function.
  final pulumi.Input<String?>? message,

  /// Specifies whether the tool call is retryable.
  final pulumi.Input<bool?>? retryable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'message': ?message, 'retryable': ?retryable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      retryable: pulumi.decodeOptionalInput(
        map['retryable'],
        pulumi.decodeBool,
      ),
    );
  }
}
