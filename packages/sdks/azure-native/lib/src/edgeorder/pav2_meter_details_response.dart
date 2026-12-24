// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Billing type PAV2 meter details.
class const Pav2MeterDetailsResponse({
  /// Represents billing type.
  /// Expected value is 'Pav2'.
  required final pulumi.Input<String> billingType,

  /// Charging type.
  required final pulumi.Input<String> chargingType,

  /// Validation status of requested data center and transport.
  required final pulumi.Input<String> meterGuid,

  /// Billing unit applicable for Pav2 billing.
  required final pulumi.Input<double> multiplier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingType': billingType,
      'chargingType': chargingType,
      'meterGuid': meterGuid,
      'multiplier': multiplier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingType: pulumi.decodeInput(map['billingType'], pulumi.decodeString),
      chargingType: pulumi.decodeInput(
        map['chargingType'],
        pulumi.decodeString,
      ),
      meterGuid: pulumi.decodeInput(map['meterGuid'], pulumi.decodeString),
      multiplier: pulumi.decodeInput(map['multiplier'], pulumi.decodeNumber),
    );
  }
}
