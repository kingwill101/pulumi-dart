// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnforcedGuardrailConfigurationModelEnforcement({
  /// List of models to exclude from enforcement of the guardrail.
  required final pulumi.Input<List<String>> excludedModels,

  /// List of models to enforce the guardrail on. Use `ALL` to enforce on all models.
  required final pulumi.Input<List<String>> includedModels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedModels': excludedModels,
      'includedModels': includedModels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedModels: pulumi.decodeInput(
        map['excludedModels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedModels: pulumi.decodeInput(
        map['includedModels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
