// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Change Tracking and Inventory service information.
class const ChangeTrackingInformationResponse({
  /// ID of Data Collection Rule (DCR) associated with this service.
  required final pulumi.Input<String> dcrId,

  /// Indicates whether the service is enabled.
  required final pulumi.Input<String> enablementStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dcrId': dcrId,
      'enablementStatus': enablementStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dcrId: pulumi.decodeInput(map['dcrId'], pulumi.decodeString),
      enablementStatus: pulumi.decodeInput(
        map['enablementStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
