// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the return carrier and customer's account with the carrier.
class const ReturnShippingResponse({
  /// The customer's account number with the carrier.
  required final pulumi.Input<String> carrierAccountNumber,

  /// The carrier's name.
  required final pulumi.Input<String> carrierName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierAccountNumber': carrierAccountNumber,
      'carrierName': carrierName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      carrierAccountNumber: pulumi.decodeInput(
        map['carrierAccountNumber'],
        pulumi.decodeString,
      ),
      carrierName: pulumi.decodeInput(map['carrierName'], pulumi.decodeString),
    );
  }
}
