// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPolicyConditionConditionSqlMinutes({
  /// Number of minutes between runs. The interval must be greater than or
  /// equal to 5 minutes and less than or equal to 1440 minutes.
  required final pulumi.Input<int> periodicity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'periodicity': periodicity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      periodicity: pulumi.decodeInput(map['periodicity'], pulumi.decodeInt),
    );
  }
}
