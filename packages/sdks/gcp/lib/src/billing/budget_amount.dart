// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_amount_specified_amount.dart';

class const BudgetAmount({
  /// Configures a budget amount that is automatically set to 100% of
  /// last period's spend.
  /// Boolean. Set value to true to use. Do not set to false, instead
  /// use the `specifiedAmount` block.
  final pulumi.Input<bool?>? lastPeriodAmount,

  /// A specified amount to use as the budget. currencyCode is
  /// optional. If specified, it must match the currency of the
  /// billing account. The currencyCode is provided on output.
  /// Structure is documented below.
  final pulumi.Input<BudgetAmountSpecifiedAmount?>? specifiedAmount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastPeriodAmount': ?lastPeriodAmount,
      'specifiedAmount':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetAmountSpecifiedAmount,
            Map<String, dynamic>
          >(specifiedAmount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastPeriodAmount: pulumi.decodeOptionalInput(
        map['lastPeriodAmount'],
        pulumi.decodeBool,
      ),
      specifiedAmount: pulumi.decodeOptionalObjectInput(
        map['specifiedAmount'],
        BudgetAmountSpecifiedAmount.fromMap,
      ),
    );
  }
}
