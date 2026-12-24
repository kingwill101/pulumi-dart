// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFlagshipFlagsResultRuleRollout({
  /// Context attribute used for sticky bucketing. Defaults to `targetingKey`. If absent at evaluation time, bucketing is random per request.
  required final pulumi.Input<String> attribute,

  /// Percentage of matching traffic (0–100, up to 2 decimal places) served this variation. For multi-way splits, use cumulative upper bounds across rules (e.g. 30, 70, 100).
  required final pulumi.Input<double> percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attribute': attribute, 'percentage': percentage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attribute: pulumi.decodeInput(map['attribute'], pulumi.decodeString),
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeNumber),
    );
  }
}
