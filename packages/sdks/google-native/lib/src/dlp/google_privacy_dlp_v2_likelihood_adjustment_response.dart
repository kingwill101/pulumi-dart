// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message for specifying an adjustment to the likelihood of a finding as part of a detection rule.
class const GooglePrivacyDlpV2LikelihoodAdjustmentResponse({
  /// Set the likelihood of a finding to a fixed value.
  required final pulumi.Input<String> fixedLikelihood,

  /// Increase or decrease the likelihood by the specified number of levels. For example, if a finding would be `POSSIBLE` without the detection rule and `relative_likelihood` is 1, then it is upgraded to `LIKELY`, while a value of -1 would downgrade it to `UNLIKELY`. Likelihood may never drop below `VERY_UNLIKELY` or exceed `VERY_LIKELY`, so applying an adjustment of 1 followed by an adjustment of -1 when base likelihood is `VERY_LIKELY` will result in a final likelihood of `LIKELY`.
  required final pulumi.Input<int> relativeLikelihood,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedLikelihood': fixedLikelihood,
      'relativeLikelihood': relativeLikelihood,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedLikelihood: pulumi.decodeInput(
        map['fixedLikelihood'],
        pulumi.decodeString,
      ),
      relativeLikelihood: pulumi.decodeInput(
        map['relativeLikelihood'],
        pulumi.decodeInt,
      ),
    );
  }
}
