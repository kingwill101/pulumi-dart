// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The start and end date for a budget.
class const BudgetTimePeriodResponse({
  /// The end date for the budget. If not provided, we default this to 10 years from the start date.
  final pulumi.Input<String?>? endDate,

  /// The start date for the budget.
  required final pulumi.Input<String> startDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endDate': ?endDate, 'startDate': startDate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      startDate: pulumi.decodeInput(map['startDate'], pulumi.decodeString),
    );
  }
}
