// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costoptimizationhub_preferences_preferences_args_doc}
/// The set of arguments for Preferences.
/// {@endtemplate}
/// {@macro pulumi_costoptimizationhub_preferences_preferences_args_doc}
class const PreferencesArgs({
  /// Customize whether the member accounts can see the "After Discounts" savings estimates. Valid values are `All` and `None`. Default value is `All`.
  final pulumi.Input<String?>? memberAccountDiscountVisibility,

  /// Customize how estimated monthly savings are calculated. Valid values are `BeforeDiscounts` and `AfterDiscounts`. Default value is `BeforeDiscounts`.
  final pulumi.Input<String?>? savingsEstimationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memberAccountDiscountVisibility': ?memberAccountDiscountVisibility,
      'savingsEstimationMode': ?savingsEstimationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memberAccountDiscountVisibility: pulumi.decodeOptionalInput(
        map['memberAccountDiscountVisibility'],
        pulumi.decodeString,
      ),
      savingsEstimationMode: pulumi.decodeOptionalInput(
        map['savingsEstimationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
