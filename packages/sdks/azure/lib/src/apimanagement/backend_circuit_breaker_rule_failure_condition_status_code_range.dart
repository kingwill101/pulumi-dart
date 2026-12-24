// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackendCircuitBreakerRuleFailureConditionStatusCodeRange({
  /// Specifies the maximum HTTP status code to consider as a failure. Possible values are between `200` and `599`.
  required final pulumi.Input<int> max,

  /// Specifies the minimum HTTP status code to consider as a failure. Possible values are between `200` and `599`.
  required final pulumi.Input<int> min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': max, 'min': min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeInput(map['min'], pulumi.decodeInt),
    );
  }
}
