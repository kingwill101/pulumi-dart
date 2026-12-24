// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_machine_spec_accelerator_type.dart';

/// Specification of a single machine.
class const GoogleCloudAiplatformV1beta1MachineSpec({
  /// The number of accelerators to attach to the machine.
  final pulumi.Input<int?>? acceleratorCount,

  /// Immutable. The type of accelerator(s) that may be attached to the machine as per accelerator_count.
  final pulumi.Input<GoogleCloudAiplatformV1beta1MachineSpecAcceleratorType?>?
  acceleratorType,

  /// Immutable. The type of the machine. See the [list of machine types supported for prediction](https://cloud.google.com/vertex-ai/docs/predictions/configure-compute#machine-types) See the [list of machine types supported for custom training](https://cloud.google.com/vertex-ai/docs/training/configure-compute#machine-types). For DeployedModel this field is optional, and the default value is `n1-standard-2`. For BatchPredictionJob or as part of WorkerPoolSpec this field is required.
  final pulumi.Input<String?>? machineType,

  /// Immutable. The topology of the TPUs. Corresponds to the TPU topologies available from GKE. (Example: tpu_topology: "2x2x1").
  final pulumi.Input<String?>? tpuTopology,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': ?acceleratorCount,
      'acceleratorType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1MachineSpecAcceleratorType,
            String
          >(acceleratorType, (value) => value.wireValue),
      'machineType': ?machineType,
      'tpuTopology': ?tpuTopology,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeOptionalInput(
        map['acceleratorCount'],
        pulumi.decodeInt,
      ),
      acceleratorType: pulumi.decodeEnumOptionalInput(
        map['acceleratorType'],
        GoogleCloudAiplatformV1beta1MachineSpecAcceleratorType.fromValue,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      tpuTopology: pulumi.decodeOptionalInput(
        map['tpuTopology'],
        pulumi.decodeString,
      ),
    );
  }
}
