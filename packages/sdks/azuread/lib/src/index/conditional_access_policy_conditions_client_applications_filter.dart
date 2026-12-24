// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConditionalAccessPolicyConditionsClientApplicationsFilter({
  /// Whether to include in, or exclude from, matching items from the policy. Supported values are `include` or `exclude`.
  required final pulumi.Input<String> mode,

  /// Condition filter to match items.
  required final pulumi.Input<String> rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode, 'rule': rule};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      rule: pulumi.decodeInput(map['rule'], pulumi.decodeString),
    );
  }
}
