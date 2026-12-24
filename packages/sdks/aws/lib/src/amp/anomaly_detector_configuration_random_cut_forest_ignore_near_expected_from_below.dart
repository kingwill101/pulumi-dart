// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnomalyDetectorConfigurationRandomCutForestIgnoreNearExpectedFromBelow({
  /// Absolute amount by which the observed value may exceed the expected value before being reported as an anomaly. Conflicts with `ratio`.
  final pulumi.Input<double?>? amount,

  /// Ratio by which the observed value may exceed the expected value before being reported as an anomaly. Must be at least `0`. Conflicts with `amount`.
  final pulumi.Input<double?>? ratio,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'amount': ?amount, 'ratio': ?ratio};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeOptionalInput(map['amount'], pulumi.decodeNumber),
      ratio: pulumi.decodeOptionalInput(map['ratio'], pulumi.decodeNumber),
    );
  }
}
