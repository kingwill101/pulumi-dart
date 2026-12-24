// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBudgetResourceGroupTimePeriod({
  /// The end date for the budget.
  required final pulumi.Input<String> endDate,

  /// The start date for the budget.
  required final pulumi.Input<String> startDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endDate': endDate, 'startDate': startDate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeInput(map['endDate'], pulumi.decodeString),
      startDate: pulumi.decodeInput(map['startDate'], pulumi.decodeString),
    );
  }
}
