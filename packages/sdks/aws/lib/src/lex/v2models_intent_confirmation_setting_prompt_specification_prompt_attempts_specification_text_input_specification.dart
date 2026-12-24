// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationTextInputSpecification({
  /// Time for which a bot waits before re-prompting a customer for text input.
  required final pulumi.Input<int> startTimeoutMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'startTimeoutMs': startTimeoutMs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTimeoutMs: pulumi.decodeInput(
        map['startTimeoutMs'],
        pulumi.decodeInt,
      ),
    );
  }
}
