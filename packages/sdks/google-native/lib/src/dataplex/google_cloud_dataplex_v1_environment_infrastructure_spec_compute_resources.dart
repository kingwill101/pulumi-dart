// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Compute resources associated with the analyze interactive workloads.
class const GoogleCloudDataplexV1EnvironmentInfrastructureSpecComputeResources({
  /// Optional. Size in GB of the disk. Default is 100 GB.
  final pulumi.Input<int?>? diskSizeGb,

  /// Optional. Max configurable nodes. If max_node_count &gt; node_count, then auto-scaling is enabled.
  final pulumi.Input<int?>? maxNodeCount,

  /// Optional. Total number of nodes in the sessions created for this environment.
  final pulumi.Input<int?>? nodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskSizeGb': ?diskSizeGb,
      'maxNodeCount': ?maxNodeCount,
      'nodeCount': ?nodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      maxNodeCount: pulumi.decodeOptionalInput(
        map['maxNodeCount'],
        pulumi.decodeInt,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
    );
  }
}
