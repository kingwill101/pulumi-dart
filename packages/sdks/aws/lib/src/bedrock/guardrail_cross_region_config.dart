// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailCrossRegionConfig({
  /// Guardrail profile ARN.
  required final pulumi.Input<String> guardrailProfileIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guardrailProfileIdentifier': guardrailProfileIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guardrailProfileIdentifier: pulumi.decodeInput(
        map['guardrailProfileIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
