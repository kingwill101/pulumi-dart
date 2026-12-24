// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiModelDevelopmentClusterOrchestratorSpecSlurmSpecNodeSet({
  /// Node-scoped Slurm settings, emitted as additional 'Key=Value' pairs on the
  /// 'NodeName=' line for this node pool's nodes in slurm.conf.
  ///
  /// Example:
  /// { "Features":     "a3mega,nvlink",
  /// "Weight":       "10",
  /// "MemSpecLimit": "4096" }
  ///
  /// On update this map is replaced wholesale; supply the complete desired set.
  final pulumi.Input<Map<String, String>?>? config,

  /// (Output)
  /// The ID of the node pool.
  required final pulumi.Input<String> nodePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'config': ?config, 'nodePoolId': nodePoolId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(
        map['config'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      nodePoolId: pulumi.decodeInput(map['nodePoolId'], pulumi.decodeString),
    );
  }
}
