// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information about the delivery package being shipped by the customer to the Microsoft data center.
class const DeliveryPackageInformationResponse({
  /// The name of the carrier that is used to ship the import or export drives.
  required final pulumi.Input<String> carrierName,

  /// The number of drives included in the package.
  final pulumi.Input<double?>? driveCount,

  /// The date when the package is shipped.
  final pulumi.Input<String?>? shipDate,

  /// The tracking number of the package.
  required final pulumi.Input<String> trackingNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierName': carrierName,
      'driveCount': ?driveCount,
      'shipDate': ?shipDate,
      'trackingNumber': trackingNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      carrierName: pulumi.decodeInput(map['carrierName'], pulumi.decodeString),
      driveCount: pulumi.decodeOptionalInput(
        map['driveCount'],
        pulumi.decodeNumber,
      ),
      shipDate: pulumi.decodeOptionalInput(
        map['shipDate'],
        pulumi.decodeString,
      ),
      trackingNumber: pulumi.decodeInput(
        map['trackingNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
