// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetCostTypes({
  /// Whether to include credits in the cost budget. Defaults to `true`.
  final pulumi.Input<bool?>? includeCredit,

  /// Whether a budget includes discounts. Defaults to `true`.
  final pulumi.Input<bool?>? includeDiscount,

  /// Whether to include other subscription costs in the cost budget. Defaults to `true`.
  final pulumi.Input<bool?>? includeOtherSubscription,

  /// Whether to include recurring costs in the cost budget. Defaults to `true`.
  final pulumi.Input<bool?>? includeRecurring,

  /// Whether to include refunds in the cost budget. Defaults to `true`.
  final pulumi.Input<bool?>? includeRefund,

  /// Whether to include subscriptions in the cost budget. Defaults to `true`.
  final pulumi.Input<bool?>? includeSubscription,

  /// Whether to include support costs in the cost budget. Defaults to `true`.
  final pulumi.Input<bool?>? includeSupport,

  /// Whether to include tax in the cost budget. Defaults to `true`.
  final pulumi.Input<bool?>? includeTax,

  /// Whether to include upfront costs in the cost budget. Defaults to `true`.
  final pulumi.Input<bool?>? includeUpfront,

  /// Whether a budget uses the amortized rate. Defaults to `false`.
  final pulumi.Input<bool?>? useAmortized,

  /// Whether to use blended costs in the cost budget. Defaults to `false`.
  final pulumi.Input<bool?>? useBlended,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeCredit': ?includeCredit,
      'includeDiscount': ?includeDiscount,
      'includeOtherSubscription': ?includeOtherSubscription,
      'includeRecurring': ?includeRecurring,
      'includeRefund': ?includeRefund,
      'includeSubscription': ?includeSubscription,
      'includeSupport': ?includeSupport,
      'includeTax': ?includeTax,
      'includeUpfront': ?includeUpfront,
      'useAmortized': ?useAmortized,
      'useBlended': ?useBlended,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeCredit: pulumi.decodeOptionalInput(
        map['includeCredit'],
        pulumi.decodeBool,
      ),
      includeDiscount: pulumi.decodeOptionalInput(
        map['includeDiscount'],
        pulumi.decodeBool,
      ),
      includeOtherSubscription: pulumi.decodeOptionalInput(
        map['includeOtherSubscription'],
        pulumi.decodeBool,
      ),
      includeRecurring: pulumi.decodeOptionalInput(
        map['includeRecurring'],
        pulumi.decodeBool,
      ),
      includeRefund: pulumi.decodeOptionalInput(
        map['includeRefund'],
        pulumi.decodeBool,
      ),
      includeSubscription: pulumi.decodeOptionalInput(
        map['includeSubscription'],
        pulumi.decodeBool,
      ),
      includeSupport: pulumi.decodeOptionalInput(
        map['includeSupport'],
        pulumi.decodeBool,
      ),
      includeTax: pulumi.decodeOptionalInput(
        map['includeTax'],
        pulumi.decodeBool,
      ),
      includeUpfront: pulumi.decodeOptionalInput(
        map['includeUpfront'],
        pulumi.decodeBool,
      ),
      useAmortized: pulumi.decodeOptionalInput(
        map['useAmortized'],
        pulumi.decodeBool,
      ),
      useBlended: pulumi.decodeOptionalInput(
        map['useBlended'],
        pulumi.decodeBool,
      ),
    );
  }
}
