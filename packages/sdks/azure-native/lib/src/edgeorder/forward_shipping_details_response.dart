// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Forward shipment details.
class const ForwardShippingDetailsResponse({
  /// Carrier Name for display purpose. Not to be used for any processing.
  required final pulumi.Input<String> carrierDisplayName,

  /// Name of the carrier.
  required final pulumi.Input<String> carrierName,

  /// TrackingId of the package.
  required final pulumi.Input<String> trackingId,

  /// TrackingUrl of the package.
  required final pulumi.Input<String> trackingUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierDisplayName': carrierDisplayName,
      'carrierName': carrierName,
      'trackingId': trackingId,
      'trackingUrl': trackingUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      carrierDisplayName: pulumi.decodeInput(
        map['carrierDisplayName'],
        pulumi.decodeString,
      ),
      carrierName: pulumi.decodeInput(map['carrierName'], pulumi.decodeString),
      trackingId: pulumi.decodeInput(map['trackingId'], pulumi.decodeString),
      trackingUrl: pulumi.decodeInput(map['trackingUrl'], pulumi.decodeString),
    );
  }
}
