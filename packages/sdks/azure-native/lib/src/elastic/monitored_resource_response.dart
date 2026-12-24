// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a resource currently being monitored by the Elastic monitor resource.
class const MonitoredResourceResponse({
  /// The ARM id of the resource.
  final pulumi.Input<String?>? id,

  /// Reason for why the resource is sending logs (or why it is not sending).
  final pulumi.Input<String?>? reasonForLogsStatus,

  /// Flag indicating the status of the resource for sending logs operation to Elastic.
  final pulumi.Input<String?>? sendingLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'reasonForLogsStatus': ?reasonForLogsStatus,
      'sendingLogs': ?sendingLogs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      reasonForLogsStatus: pulumi.decodeOptionalInput(
        map['reasonForLogsStatus'],
        pulumi.decodeString,
      ),
      sendingLogs: pulumi.decodeOptionalInput(
        map['sendingLogs'],
        pulumi.decodeString,
      ),
    );
  }
}
