// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Package carrier details.
class const PackageCarrierDetailsResponse({
  /// Carrier Account Number of customer for customer disk.
  final pulumi.Input<String?>? carrierAccountNumber,

  /// Name of the carrier.
  final pulumi.Input<String?>? carrierName,

  /// Tracking Id of shipment.
  final pulumi.Input<String?>? trackingId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierAccountNumber': ?carrierAccountNumber,
      'carrierName': ?carrierName,
      'trackingId': ?trackingId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      carrierAccountNumber: pulumi.decodeOptionalInput(
        map['carrierAccountNumber'],
        pulumi.decodeString,
      ),
      carrierName: pulumi.decodeOptionalInput(
        map['carrierName'],
        pulumi.decodeString,
      ),
      trackingId: pulumi.decodeOptionalInput(
        map['trackingId'],
        pulumi.decodeString,
      ),
    );
  }
}
