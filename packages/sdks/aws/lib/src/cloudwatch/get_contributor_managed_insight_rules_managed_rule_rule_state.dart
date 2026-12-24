// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetContributorManagedInsightRulesManagedRuleRuleState({
  /// Name of the Contributor Insights rule that contains data for the specified Amazon Web Services resource.
  required final pulumi.Input<String> ruleName,

  /// Indicates whether the rule is enabled or disabled.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ruleName': ruleName, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
