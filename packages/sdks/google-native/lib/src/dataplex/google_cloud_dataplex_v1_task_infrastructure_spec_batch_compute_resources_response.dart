// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Batch compute resources associated with the task.
class const GoogleCloudDataplexV1TaskInfrastructureSpecBatchComputeResourcesResponse({
  /// Optional. Total number of job executors. Executor Count should be between 2 and 100. Default=2
  required final pulumi.Input<int> executorsCount,

  /// Optional. Max configurable executors. If max_executors_count &gt; executors_count, then auto-scaling is enabled. Max Executor Count should be between 2 and 1000. Default=1000
  required final pulumi.Input<int> maxExecutorsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executorsCount': executorsCount,
      'maxExecutorsCount': maxExecutorsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executorsCount: pulumi.decodeInput(
        map['executorsCount'],
        pulumi.decodeInt,
      ),
      maxExecutorsCount: pulumi.decodeInput(
        map['maxExecutorsCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
