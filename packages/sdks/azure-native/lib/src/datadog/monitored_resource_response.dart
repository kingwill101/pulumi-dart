// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a resource currently being monitored by the Datadog monitor resource.
class const MonitoredResourceResponse({
  /// The ARM id of the resource.
  final pulumi.Input<String?>? id,

  /// Reason for why the resource is sending logs (or why it is not sending).
  final pulumi.Input<String?>? reasonForLogsStatus,

  /// Reason for why the resource is sending metrics (or why it is not sending).
  final pulumi.Input<String?>? reasonForMetricsStatus,

  /// Flag indicating if resource is sending logs to Datadog.
  final pulumi.Input<bool?>? sendingLogs,

  /// Flag indicating if resource is sending metrics to Datadog.
  final pulumi.Input<bool?>? sendingMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'reasonForLogsStatus': ?reasonForLogsStatus,
      'reasonForMetricsStatus': ?reasonForMetricsStatus,
      'sendingLogs': ?sendingLogs,
      'sendingMetrics': ?sendingMetrics,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      reasonForLogsStatus: pulumi.decodeOptionalInput(
        map['reasonForLogsStatus'],
        pulumi.decodeString,
      ),
      reasonForMetricsStatus: pulumi.decodeOptionalInput(
        map['reasonForMetricsStatus'],
        pulumi.decodeString,
      ),
      sendingLogs: pulumi.decodeOptionalInput(
        map['sendingLogs'],
        pulumi.decodeBool,
      ),
      sendingMetrics: pulumi.decodeOptionalInput(
        map['sendingMetrics'],
        pulumi.decodeBool,
      ),
    );
  }
}
