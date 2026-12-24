// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReservedCacheNodeRecurringCharge({
  required final pulumi.Input<double> recurringChargeAmount,
  required final pulumi.Input<String> recurringChargeFrequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recurringChargeAmount': recurringChargeAmount,
      'recurringChargeFrequency': recurringChargeFrequency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recurringChargeAmount: pulumi.decodeInput(
        map['recurringChargeAmount'],
        pulumi.decodeNumber,
      ),
      recurringChargeFrequency: pulumi.decodeInput(
        map['recurringChargeFrequency'],
        pulumi.decodeString,
      ),
    );
  }
}
