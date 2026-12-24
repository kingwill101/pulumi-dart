// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Tracking courier information.
class const TrackingInfoResponse({
  /// Name of the carrier used in the delivery.
  final pulumi.Input<String?>? carrierName,

  /// Serial number of the device being tracked.
  final pulumi.Input<String?>? serialNumber,

  /// Tracking ID of the shipment.
  final pulumi.Input<String?>? trackingId,

  /// Tracking URL of the shipment.
  final pulumi.Input<String?>? trackingUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierName': ?carrierName,
      'serialNumber': ?serialNumber,
      'trackingId': ?trackingId,
      'trackingUrl': ?trackingUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      carrierName: pulumi.decodeOptionalInput(
        map['carrierName'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      trackingId: pulumi.decodeOptionalInput(
        map['trackingId'],
        pulumi.decodeString,
      ),
      trackingUrl: pulumi.decodeOptionalInput(
        map['trackingUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
