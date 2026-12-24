// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_money_response_billingbudgets_v1beta1.dart';

/// The budgeted amount for each usage period.
class const GoogleCloudBillingBudgetsV1beta1BudgetAmountResponse({
  /// Use the last period's actual spend as the budget for the present period. LastPeriodAmount can only be set when the budget's time period is a Filter.calendar_period. It cannot be set in combination with Filter.custom_period.
  required final pulumi.Input<Map<String, dynamic>> lastPeriodAmount,

  /// A specified amount to use as the budget. `currency_code` is optional. If specified when creating a budget, it must match the currency of the billing account. If specified when updating a budget, it must match the currency_code of the existing budget. The `currency_code` is provided on output.
  required final pulumi.Input<GoogleTypeMoneyResponseBillingbudgetsV1beta1>
  specifiedAmount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastPeriodAmount': lastPeriodAmount,
      'specifiedAmount':
          pulumi.Input.mapInputValue<
            GoogleTypeMoneyResponseBillingbudgetsV1beta1,
            Map<String, dynamic>
          >(specifiedAmount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastPeriodAmount: pulumi.decodeInput(
        map['lastPeriodAmount'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      specifiedAmount: pulumi.decodeObjectInput(
        map['specifiedAmount'],
        GoogleTypeMoneyResponseBillingbudgetsV1beta1.fromMap,
      ),
    );
  }
}
