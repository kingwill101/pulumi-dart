// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetThresholdRule({
  /// The type of basis used to determine if spend has passed
  /// the threshold.
  /// Default value is `CURRENT_SPEND`.
  /// Possible values are: `CURRENT_SPEND`, `FORECASTED_SPEND`.
  final pulumi.Input<String?>? spendBasis,

  /// Send an alert when this threshold is exceeded. This is a
  /// 1.0-based percentage, so 0.5 = 50%. Must be &gt;= 0.
  required final pulumi.Input<double> thresholdPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'spendBasis': ?spendBasis,
      'thresholdPercent': thresholdPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      spendBasis: pulumi.decodeOptionalInput(
        map['spendBasis'],
        pulumi.decodeString,
      ),
      thresholdPercent: pulumi.decodeInput(
        map['thresholdPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
