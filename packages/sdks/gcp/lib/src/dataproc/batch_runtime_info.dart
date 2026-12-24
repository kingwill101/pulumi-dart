// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_runtime_info_approximate_usage.dart';
import 'batch_runtime_info_current_usage.dart';

class const BatchRuntimeInfo({
  /// (Output)
  /// Approximate workload resource usage, calculated when the workload completes(see [Dataproc Serverless pricing](https://cloud.google.com/dataproc-serverless/pricing))
  /// Structure is documented below.
  final pulumi.Input<List<BatchRuntimeInfoApproximateUsage>?>?
  approximateUsages,

  /// (Output)
  /// Snapshot of current workload resource usage(see [Dataproc Serverless pricing](https://cloud.google.com/dataproc-serverless/pricing))
  /// Structure is documented below.
  final pulumi.Input<List<BatchRuntimeInfoCurrentUsage>?>? currentUsages,

  /// (Output)
  /// A URI pointing to the location of the diagnostics tarball.
  final pulumi.Input<String?>? diagnosticOutputUri,

  /// (Output)
  /// Map of remote access endpoints (such as web interfaces and APIs) to their URIs.
  final pulumi.Input<Map<String, String>?>? endpoints,

  /// (Output)
  /// A URI pointing to the location of the stdout and stderr of the workload.
  final pulumi.Input<String?>? outputUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approximateUsages':
          ?pulumi.Input.mapOptionalInputValue<
            List<BatchRuntimeInfoApproximateUsage>,
            List<Map<String, dynamic>>
          >(
            approximateUsages,
            (value) =>
                pulumi.Input.encodeList<
                  BatchRuntimeInfoApproximateUsage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'currentUsages':
          ?pulumi.Input.mapOptionalInputValue<
            List<BatchRuntimeInfoCurrentUsage>,
            List<Map<String, dynamic>>
          >(
            currentUsages,
            (value) =>
                pulumi.Input.encodeList<
                  BatchRuntimeInfoCurrentUsage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diagnosticOutputUri': ?diagnosticOutputUri,
      'endpoints': ?endpoints,
      'outputUri': ?outputUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approximateUsages: pulumi.decodeOptionalInput(
        map['approximateUsages'],
        (value) => pulumi.decodeObjectList(
          value,
          BatchRuntimeInfoApproximateUsage.fromMap,
        ),
      ),
      currentUsages: pulumi.decodeOptionalInput(
        map['currentUsages'],
        (value) => pulumi.decodeObjectList(
          value,
          BatchRuntimeInfoCurrentUsage.fromMap,
        ),
      ),
      diagnosticOutputUri: pulumi.decodeOptionalInput(
        map['diagnosticOutputUri'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      outputUri: pulumi.decodeOptionalInput(
        map['outputUri'],
        pulumi.decodeString,
      ),
    );
  }
}
