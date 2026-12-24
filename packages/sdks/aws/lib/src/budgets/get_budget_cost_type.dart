// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBudgetCostType({
  /// Whether to include credits in the cost budget.
  required final pulumi.Input<bool> includeCredit,

  /// Whether to include discounts in the cost budget.
  required final pulumi.Input<bool> includeDiscount,

  /// Whether to include other subscription costs in the cost budget.
  required final pulumi.Input<bool> includeOtherSubscription,

  /// Whether to include recurring costs in the cost budget.
  required final pulumi.Input<bool> includeRecurring,

  /// Whether to include refunds in the cost budget.
  required final pulumi.Input<bool> includeRefund,

  /// Whether to include subscriptions in the cost budget.
  required final pulumi.Input<bool> includeSubscription,

  /// Whether to include support costs in the cost budget.
  required final pulumi.Input<bool> includeSupport,

  /// Whether to include tax in the cost budget.
  required final pulumi.Input<bool> includeTax,

  /// Whether to include upfront costs in the cost budget.
  required final pulumi.Input<bool> includeUpfront,

  /// Whether the budget uses the amortized rate.
  required final pulumi.Input<bool> useAmortized,

  /// Whether to use blended costs in the cost budget.
  required final pulumi.Input<bool> useBlended,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeCredit': includeCredit,
      'includeDiscount': includeDiscount,
      'includeOtherSubscription': includeOtherSubscription,
      'includeRecurring': includeRecurring,
      'includeRefund': includeRefund,
      'includeSubscription': includeSubscription,
      'includeSupport': includeSupport,
      'includeTax': includeTax,
      'includeUpfront': includeUpfront,
      'useAmortized': useAmortized,
      'useBlended': useBlended,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeCredit: pulumi.decodeInput(
        map['includeCredit'],
        pulumi.decodeBool,
      ),
      includeDiscount: pulumi.decodeInput(
        map['includeDiscount'],
        pulumi.decodeBool,
      ),
      includeOtherSubscription: pulumi.decodeInput(
        map['includeOtherSubscription'],
        pulumi.decodeBool,
      ),
      includeRecurring: pulumi.decodeInput(
        map['includeRecurring'],
        pulumi.decodeBool,
      ),
      includeRefund: pulumi.decodeInput(
        map['includeRefund'],
        pulumi.decodeBool,
      ),
      includeSubscription: pulumi.decodeInput(
        map['includeSubscription'],
        pulumi.decodeBool,
      ),
      includeSupport: pulumi.decodeInput(
        map['includeSupport'],
        pulumi.decodeBool,
      ),
      includeTax: pulumi.decodeInput(map['includeTax'], pulumi.decodeBool),
      includeUpfront: pulumi.decodeInput(
        map['includeUpfront'],
        pulumi.decodeBool,
      ),
      useAmortized: pulumi.decodeInput(map['useAmortized'], pulumi.decodeBool),
      useBlended: pulumi.decodeInput(map['useBlended'], pulumi.decodeBool),
    );
  }
}
