// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBudgetAutoAdjustDataHistoricalOption({
  /// Number of budget periods included in the moving-average calculation that determines the auto-adjusted budget amount.
  required final pulumi.Input<int> budgetAdjustmentPeriod,

  /// Number of budget periods in the `budgetAdjustmentPeriod` included in the calculation of the current budget limit.
  required final pulumi.Input<int> lookbackAvailablePeriods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'budgetAdjustmentPeriod': budgetAdjustmentPeriod,
      'lookbackAvailablePeriods': lookbackAvailablePeriods,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      budgetAdjustmentPeriod: pulumi.decodeInput(
        map['budgetAdjustmentPeriod'],
        pulumi.decodeInt,
      ),
      lookbackAvailablePeriods: pulumi.decodeInput(
        map['lookbackAvailablePeriods'],
        pulumi.decodeInt,
      ),
    );
  }
}
