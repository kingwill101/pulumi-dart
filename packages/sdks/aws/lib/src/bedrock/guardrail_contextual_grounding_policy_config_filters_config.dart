// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailContextualGroundingPolicyConfigFiltersConfig({
  /// Threshold for this filter.
  required final pulumi.Input<double> threshold,

  /// Type of contextual grounding filter.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'threshold': threshold, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
