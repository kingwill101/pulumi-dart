// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReservedInstanceRecurringCharge({
  /// Amount of the recurring charge.
  final pulumi.Input<int?>? recurringChargeAmount,

  /// Frequency of the recurring charge.
  final pulumi.Input<String?>? recurringChargeFrequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurringChargeAmount': ?recurringChargeAmount,
      'recurringChargeFrequency': ?recurringChargeFrequency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurringChargeAmount: pulumi.decodeOptionalInput(
        map['recurringChargeAmount'],
        pulumi.decodeInt,
      ),
      recurringChargeFrequency: pulumi.decodeOptionalInput(
        map['recurringChargeFrequency'],
        pulumi.decodeString,
      ),
    );
  }
}
