// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_disk_spec.dart';
import 'google_cloud_aiplatform_v1beta1_machine_spec.dart';
import 'google_cloud_aiplatform_v1beta1_resource_pool_autoscaling_spec.dart';

/// Represents the spec of a group of resources of the same type, for example machine type, disk, and accelerators, in a PersistentResource.
class const GoogleCloudAiplatformV1beta1ResourcePool({
  /// Optional. Optional spec to configure GKE autoscaling
  final pulumi.Input<GoogleCloudAiplatformV1beta1ResourcePoolAutoscalingSpec?>?
  autoscalingSpec,

  /// Optional. Disk spec for the machine in this node pool.
  final pulumi.Input<GoogleCloudAiplatformV1beta1DiskSpec?>? diskSpec,

  /// Immutable. The unique ID in a PersistentResource for referring to this resource pool. User can specify it if necessary. Otherwise, it's generated automatically.
  final pulumi.Input<String?>? id,

  /// Immutable. The specification of a single machine.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1MachineSpec>
  machineSpec,

  /// Optional. The total number of machines to use for this resource pool.
  final pulumi.Input<String?>? replicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1ResourcePoolAutoscalingSpec,
            Map<String, dynamic>
          >(autoscalingSpec, (value) => value.toMap()),
      'diskSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1DiskSpec,
            Map<String, dynamic>
          >(diskSpec, (value) => value.toMap()),
      'id': ?id,
      'machineSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1MachineSpec,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'replicaCount': ?replicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingSpec: pulumi.decodeOptionalObjectInput(
        map['autoscalingSpec'],
        GoogleCloudAiplatformV1beta1ResourcePoolAutoscalingSpec.fromMap,
      ),
      diskSpec: pulumi.decodeOptionalObjectInput(
        map['diskSpec'],
        GoogleCloudAiplatformV1beta1DiskSpec.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      machineSpec: pulumi.decodeObjectInput(
        map['machineSpec'],
        GoogleCloudAiplatformV1beta1MachineSpec.fromMap,
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeString,
      ),
    );
  }
}
