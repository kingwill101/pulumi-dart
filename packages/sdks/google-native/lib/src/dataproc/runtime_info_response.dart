// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'usage_metrics_response.dart';
import 'usage_snapshot_response.dart';

/// Runtime information about workload execution.
class const RuntimeInfoResponse({
  /// Approximate workload resource usage, calculated when the workload completes (see Dataproc Serverless pricing (https://cloud.google.com/dataproc-serverless/pricing)).Note: This metric calculation may change in the future, for example, to capture cumulative workload resource consumption during workload execution (see the Dataproc Serverless release notes (https://cloud.google.com/dataproc-serverless/docs/release-notes) for announcements, changes, fixes and other Dataproc developments).
  required final pulumi.Input<UsageMetricsResponse> approximateUsage,

  /// Snapshot of current workload resource usage.
  required final pulumi.Input<UsageSnapshotResponse> currentUsage,

  /// A URI pointing to the location of the diagnostics tarball.
  required final pulumi.Input<String> diagnosticOutputUri,

  /// Map of remote access endpoints (such as web interfaces and APIs) to their URIs.
  required final pulumi.Input<Map<String, String>> endpoints,

  /// A URI pointing to the location of the stdout and stderr of the workload.
  required final pulumi.Input<String> outputUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approximateUsage':
          pulumi.Input.mapInputValue<
            UsageMetricsResponse,
            Map<String, dynamic>
          >(approximateUsage, (value) => value.toMap()),
      'currentUsage':
          pulumi.Input.mapInputValue<
            UsageSnapshotResponse,
            Map<String, dynamic>
          >(currentUsage, (value) => value.toMap()),
      'diagnosticOutputUri': diagnosticOutputUri,
      'endpoints': endpoints,
      'outputUri': outputUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approximateUsage: pulumi.decodeObjectInput(
        map['approximateUsage'],
        UsageMetricsResponse.fromMap,
      ),
      currentUsage: pulumi.decodeObjectInput(
        map['currentUsage'],
        UsageSnapshotResponse.fromMap,
      ),
      diagnosticOutputUri: pulumi.decodeInput(
        map['diagnosticOutputUri'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      outputUri: pulumi.decodeInput(map['outputUri'], pulumi.decodeString),
    );
  }
}
