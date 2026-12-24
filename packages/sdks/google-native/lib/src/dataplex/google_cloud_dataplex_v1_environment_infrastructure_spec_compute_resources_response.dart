// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Compute resources associated with the analyze interactive workloads.
class const GoogleCloudDataplexV1EnvironmentInfrastructureSpecComputeResourcesResponse({
  /// Optional. Size in GB of the disk. Default is 100 GB.
  required final pulumi.Input<int> diskSizeGb,

  /// Optional. Max configurable nodes. If max_node_count &gt; node_count, then auto-scaling is enabled.
  required final pulumi.Input<int> maxNodeCount,

  /// Optional. Total number of nodes in the sessions created for this environment.
  required final pulumi.Input<int> nodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskSizeGb': diskSizeGb,
      'maxNodeCount': maxNodeCount,
      'nodeCount': nodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      maxNodeCount: pulumi.decodeInput(map['maxNodeCount'], pulumi.decodeInt),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
    );
  }
}
