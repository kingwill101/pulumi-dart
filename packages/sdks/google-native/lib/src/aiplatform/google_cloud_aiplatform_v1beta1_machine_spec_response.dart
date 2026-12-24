// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification of a single machine.
class const GoogleCloudAiplatformV1beta1MachineSpecResponse({
  /// The number of accelerators to attach to the machine.
  required final pulumi.Input<int> acceleratorCount,

  /// Immutable. The type of accelerator(s) that may be attached to the machine as per accelerator_count.
  required final pulumi.Input<String> acceleratorType,

  /// Immutable. The type of the machine. See the [list of machine types supported for prediction](https://cloud.google.com/vertex-ai/docs/predictions/configure-compute#machine-types) See the [list of machine types supported for custom training](https://cloud.google.com/vertex-ai/docs/training/configure-compute#machine-types). For DeployedModel this field is optional, and the default value is `n1-standard-2`. For BatchPredictionJob or as part of WorkerPoolSpec this field is required.
  required final pulumi.Input<String> machineType,

  /// Immutable. The topology of the TPUs. Corresponds to the TPU topologies available from GKE. (Example: tpu_topology: "2x2x1").
  required final pulumi.Input<String> tpuTopology,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': acceleratorCount,
      'acceleratorType': acceleratorType,
      'machineType': machineType,
      'tpuTopology': tpuTopology,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeInput(
        map['acceleratorCount'],
        pulumi.decodeInt,
      ),
      acceleratorType: pulumi.decodeInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      tpuTopology: pulumi.decodeInput(map['tpuTopology'], pulumi.decodeString),
    );
  }
}
