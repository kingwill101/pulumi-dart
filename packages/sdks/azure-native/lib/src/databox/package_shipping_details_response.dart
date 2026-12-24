// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// package shipping details
class const PackageShippingDetailsResponse({
  /// Name of the carrier.
  required final pulumi.Input<String> carrierName,

  /// Tracking Id of shipment.
  required final pulumi.Input<String> trackingId,

  /// Url where shipment can be tracked.
  required final pulumi.Input<String> trackingUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierName': carrierName,
      'trackingId': trackingId,
      'trackingUrl': trackingUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      carrierName: pulumi.decodeInput(map['carrierName'], pulumi.decodeString),
      trackingId: pulumi.decodeInput(map['trackingId'], pulumi.decodeString),
      trackingUrl: pulumi.decodeInput(map['trackingUrl'], pulumi.decodeString),
    );
  }
}
