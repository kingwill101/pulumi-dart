// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodeMonitoringDataResponse({
  /// Unmatched properties from the message are deserialized in this collection.
  required final pulumi.Input<Map<String, dynamic>> additionalProperties,

  /// Available memory (MB) on the integration runtime node.
  required final pulumi.Input<int> availableMemoryInMB,

  /// Maximum concurrent jobs on the integration runtime node.
  required final pulumi.Input<int> concurrentJobsLimit,

  /// The number of jobs currently running on the integration runtime node.
  required final pulumi.Input<int> concurrentJobsRunning,

  /// CPU percentage on the integration runtime node.
  required final pulumi.Input<int> cpuUtilization,

  /// The maximum concurrent jobs in this integration runtime.
  required final pulumi.Input<int> maxConcurrentJobs,

  /// Name of the integration runtime node.
  required final pulumi.Input<String> nodeName,

  /// Received bytes on the integration runtime node.
  required final pulumi.Input<double> receivedBytes,

  /// Sent bytes on the integration runtime node.
  required final pulumi.Input<double> sentBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': additionalProperties,
      'availableMemoryInMB': availableMemoryInMB,
      'concurrentJobsLimit': concurrentJobsLimit,
      'concurrentJobsRunning': concurrentJobsRunning,
      'cpuUtilization': cpuUtilization,
      'maxConcurrentJobs': maxConcurrentJobs,
      'nodeName': nodeName,
      'receivedBytes': receivedBytes,
      'sentBytes': sentBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      availableMemoryInMB: pulumi.decodeInput(
        map['availableMemoryInMB'],
        pulumi.decodeInt,
      ),
      concurrentJobsLimit: pulumi.decodeInput(
        map['concurrentJobsLimit'],
        pulumi.decodeInt,
      ),
      concurrentJobsRunning: pulumi.decodeInput(
        map['concurrentJobsRunning'],
        pulumi.decodeInt,
      ),
      cpuUtilization: pulumi.decodeInput(
        map['cpuUtilization'],
        pulumi.decodeInt,
      ),
      maxConcurrentJobs: pulumi.decodeInput(
        map['maxConcurrentJobs'],
        pulumi.decodeInt,
      ),
      nodeName: pulumi.decodeInput(map['nodeName'], pulumi.decodeString),
      receivedBytes: pulumi.decodeInput(
        map['receivedBytes'],
        pulumi.decodeNumber,
      ),
      sentBytes: pulumi.decodeInput(map['sentBytes'], pulumi.decodeNumber),
    );
  }
}
