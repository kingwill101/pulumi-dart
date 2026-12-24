// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A private IP address bound to the availability group listener.
class const PrivateIPAddressResponse({
  /// Private IP address bound to the availability group listener.
  final pulumi.Input<String?>? ipAddress,

  /// Subnet used to include private IP.
  final pulumi.Input<String?>? subnetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ?ipAddress,
      'subnetResourceId': ?subnetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      subnetResourceId: pulumi.decodeOptionalInput(
        map['subnetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
