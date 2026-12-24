// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_disk_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_machine_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_resource_pool_autoscaling_spec_response.dart';

/// Represents the spec of a group of resources of the same type, for example machine type, disk, and accelerators, in a PersistentResource.
class const GoogleCloudAiplatformV1beta1ResourcePoolResponse({
  /// Optional. Optional spec to configure GKE autoscaling
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ResourcePoolAutoscalingSpecResponse
  >
  autoscalingSpec,

  /// Optional. Disk spec for the machine in this node pool.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1DiskSpecResponse>
  diskSpec,

  /// Immutable. The specification of a single machine.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1MachineSpecResponse>
  machineSpec,

  /// Optional. The total number of machines to use for this resource pool.
  required final pulumi.Input<String> replicaCount,

  /// The number of machines currently in use by training jobs for this resource pool. Will replace idle_replica_count.
  required final pulumi.Input<String> usedReplicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ResourcePoolAutoscalingSpecResponse,
            Map<String, dynamic>
          >(autoscalingSpec, (value) => value.toMap()),
      'diskSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1DiskSpecResponse,
            Map<String, dynamic>
          >(diskSpec, (value) => value.toMap()),
      'machineSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1MachineSpecResponse,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'replicaCount': replicaCount,
      'usedReplicaCount': usedReplicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingSpec: pulumi.decodeObjectInput(
        map['autoscalingSpec'],
        GoogleCloudAiplatformV1beta1ResourcePoolAutoscalingSpecResponse.fromMap,
      ),
      diskSpec: pulumi.decodeObjectInput(
        map['diskSpec'],
        GoogleCloudAiplatformV1beta1DiskSpecResponse.fromMap,
      ),
      machineSpec: pulumi.decodeObjectInput(
        map['machineSpec'],
        GoogleCloudAiplatformV1beta1MachineSpecResponse.fromMap,
      ),
      replicaCount: pulumi.decodeInput(
        map['replicaCount'],
        pulumi.decodeString,
      ),
      usedReplicaCount: pulumi.decodeInput(
        map['usedReplicaCount'],
        pulumi.decodeString,
      ),
    );
  }
}
