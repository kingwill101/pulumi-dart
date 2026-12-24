// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessPoliciesResultRequireUserRiskScore({
  /// A list of risk score levels to match. Values can be low, medium, high, or unscored.
  required final pulumi.Input<List<String>> userRiskScores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userRiskScores': userRiskScores};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userRiskScores: pulumi.decodeInput(
        map['userRiskScores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
