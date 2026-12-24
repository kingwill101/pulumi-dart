// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReceivedLicenseReceivedMetadata({
  /// A list of allowed operations.
  required final pulumi.Input<List<String>> allowedOperations,

  /// Received status.
  required final pulumi.Input<String> receivedStatus,

  /// Received status reason.
  required final pulumi.Input<String> receivedStatusReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOperations': allowedOperations,
      'receivedStatus': receivedStatus,
      'receivedStatusReason': receivedStatusReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOperations: pulumi.decodeInput(
        map['allowedOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      receivedStatus: pulumi.decodeInput(
        map['receivedStatus'],
        pulumi.decodeString,
      ),
      receivedStatusReason: pulumi.decodeInput(
        map['receivedStatusReason'],
        pulumi.decodeString,
      ),
    );
  }
}
