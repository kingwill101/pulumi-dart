// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The forecasted cost which is being tracked for a budget.
///
/// Supported for CategoryType(s): Cost.
class const ForecastSpendResponse({
  /// The forecasted cost for the total time period which is being tracked by the budget. This value is only provided if the budget contains a forecast alert type.
  required final pulumi.Input<double> amount,

  /// The unit of measure for the budget amount.
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'amount': amount, 'unit': unit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeInput(map['amount'], pulumi.decodeNumber),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
