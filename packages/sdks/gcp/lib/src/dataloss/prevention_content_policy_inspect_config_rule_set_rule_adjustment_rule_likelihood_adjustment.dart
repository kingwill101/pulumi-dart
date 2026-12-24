// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionContentPolicyInspectConfigRuleSetRuleAdjustmentRuleLikelihoodAdjustment({
  /// Set the likelihood of a finding to a fixed value. Either this or relativeLikelihood can be set.
  /// Possible values are: `VERY_UNLIKELY`, `UNLIKELY`, `POSSIBLE`, `LIKELY`, `VERY_LIKELY`.
  required final pulumi.Input<String> fixedLikelihood,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fixedLikelihood': fixedLikelihood};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedLikelihood: pulumi.decodeInput(
        map['fixedLikelihood'],
        pulumi.decodeString,
      ),
    );
  }
}
