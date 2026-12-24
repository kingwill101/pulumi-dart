// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionContentPolicyInspectConfigCustomInfoTypeDetectionRuleHotwordRuleLikelihoodAdjustment({
  /// Set the likelihood of a finding to a fixed value. Either this or relativeLikelihood can be set.
  /// Possible values are: `VERY_UNLIKELY`, `UNLIKELY`, `POSSIBLE`, `LIKELY`, `VERY_LIKELY`.
  final pulumi.Input<String?>? fixedLikelihood,

  /// Increase or decrease the likelihood by the specified number of levels.
  final pulumi.Input<int?>? relativeLikelihood,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedLikelihood': ?fixedLikelihood,
      'relativeLikelihood': ?relativeLikelihood,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedLikelihood: pulumi.decodeOptionalInput(
        map['fixedLikelihood'],
        pulumi.decodeString,
      ),
      relativeLikelihood: pulumi.decodeOptionalInput(
        map['relativeLikelihood'],
        pulumi.decodeInt,
      ),
    );
  }
}
