// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetAutoAdjustDataHistoricalOptions({
  /// Number of budget periods included in the moving-average calculation that determines your auto-adjusted budget amount.
  required final pulumi.Input<int> budgetAdjustmentPeriod,

  /// Integer that describes how many budget periods in your BudgetAdjustmentPeriod are included in the calculation of your current budget limit. If the first budget period in your BudgetAdjustmentPeriod has no cost data, then that budget period isn’t included in the average that determines your budget limit. You can’t set your own LookBackAvailablePeriods. The value is automatically calculated from the `budgetAdjustmentPeriod` and your historical cost data.
  final pulumi.Input<int?>? lookbackAvailablePeriods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'budgetAdjustmentPeriod': budgetAdjustmentPeriod,
      'lookbackAvailablePeriods': ?lookbackAvailablePeriods,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      budgetAdjustmentPeriod: pulumi.decodeInput(
        map['budgetAdjustmentPeriod'],
        pulumi.decodeInt,
      ),
      lookbackAvailablePeriods: pulumi.decodeOptionalInput(
        map['lookbackAvailablePeriods'],
        pulumi.decodeInt,
      ),
    );
  }
}
