// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_budget_filter_custom_period_end_date.dart';
import 'budget_budget_filter_custom_period_start_date.dart';

class const BudgetBudgetFilterCustomPeriod({
  /// Optional. The end date of the time period. Budgets with elapsed end date won't be processed.
  /// If unset, specifies to track all usage incurred since the startDate.
  /// Structure is documented below.
  final pulumi.Input<BudgetBudgetFilterCustomPeriodEndDate?>? endDate,

  /// A start date is required. The start date must be after January 1, 2017.
  /// Structure is documented below.
  required final pulumi.Input<BudgetBudgetFilterCustomPeriodStartDate>
  startDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetBudgetFilterCustomPeriodEndDate,
            Map<String, dynamic>
          >(endDate, (value) => value.toMap()),
      'startDate':
          pulumi.Input.mapInputValue<
            BudgetBudgetFilterCustomPeriodStartDate,
            Map<String, dynamic>
          >(startDate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeOptionalObjectInput(
        map['endDate'],
        BudgetBudgetFilterCustomPeriodEndDate.fromMap,
      ),
      startDate: pulumi.decodeObjectInput(
        map['startDate'],
        BudgetBudgetFilterCustomPeriodStartDate.fromMap,
      ),
    );
  }
}
