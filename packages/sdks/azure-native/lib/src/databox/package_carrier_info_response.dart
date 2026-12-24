// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// package carrier info
class const PackageCarrierInfoResponse({
  /// Name of the carrier.
  final pulumi.Input<String?>? carrierName,

  /// Tracking Id of shipment.
  final pulumi.Input<String?>? trackingId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierName': ?carrierName,
      'trackingId': ?trackingId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
