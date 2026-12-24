// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Preferences resources.
class const PreferencesState({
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
