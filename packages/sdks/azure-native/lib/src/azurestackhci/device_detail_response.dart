// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Device details.
class const DeviceDetailResponse({
  /// Resource Id of group device belongs to.
  required final pulumi.Input<String> claimedBy,

  /// Resource Id of the device.
  final pulumi.Input<String?>? deviceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimedBy': claimedBy,
      'deviceResourceId': ?deviceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimedBy: pulumi.decodeInput(map['claimedBy'], pulumi.decodeString),
      deviceResourceId: pulumi.decodeOptionalInput(
        map['deviceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
