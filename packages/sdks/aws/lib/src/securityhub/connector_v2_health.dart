// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorV2Health({
  /// Status of the connector.
  required final pulumi.Input<String> connectorStatus,

  /// Timestamp for the time the health status was checked.
  required final pulumi.Input<String> lastCheckedAt,

  /// Message for the reason of `connectorStatus` change.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorStatus': connectorStatus,
      'lastCheckedAt': lastCheckedAt,
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorStatus: pulumi.decodeInput(
        map['connectorStatus'],
        pulumi.decodeString,
      ),
      lastCheckedAt: pulumi.decodeInput(
        map['lastCheckedAt'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
