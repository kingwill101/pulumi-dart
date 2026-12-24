// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_persistent_resource_resource_pool_autoscaling_spec.dart';
import 'ai_persistent_resource_resource_pool_disk_spec.dart';
import 'ai_persistent_resource_resource_pool_machine_spec.dart';

class const AiPersistentResourceResourcePool({
  /// The min/max number of replicas allowed if enabling autoscaling
  /// Structure is documented below.
  final pulumi.Input<AiPersistentResourceResourcePoolAutoscalingSpec?>?
  autoscalingSpec,

  /// Represents the spec of disk options.
  /// Structure is documented below.
  final pulumi.Input<AiPersistentResourceResourcePoolDiskSpec?>? diskSpec,

  /// The unique ID in a PersistentResource for referring to this resource pool.
  /// User can specify it if necessary. Otherwise, it's generated
  /// automatically.
  final pulumi.Input<String?>? id,

  /// Specification of a single machine.
  /// Structure is documented below.
  required final pulumi.Input<AiPersistentResourceResourcePoolMachineSpec>
  machineSpec,

  /// The total number of machines to use for this resource pool.
  final pulumi.Input<String?>? replicaCount,

  /// (Output)
  /// The number of machines currently in use by training jobs for this resource
  /// pool. Will replace idle_replica_count.
  final pulumi.Input<String?>? usedReplicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiPersistentResourceResourcePoolAutoscalingSpec,
            Map<String, dynamic>
          >(autoscalingSpec, (value) => value.toMap()),
      'diskSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiPersistentResourceResourcePoolDiskSpec,
            Map<String, dynamic>
          >(diskSpec, (value) => value.toMap()),
      'id': ?id,
      'machineSpec':
          pulumi.Input.mapInputValue<
            AiPersistentResourceResourcePoolMachineSpec,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'replicaCount': ?replicaCount,
      'usedReplicaCount': ?usedReplicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingSpec: pulumi.decodeOptionalObjectInput(
        map['autoscalingSpec'],
        AiPersistentResourceResourcePoolAutoscalingSpec.fromMap,
      ),
      diskSpec: pulumi.decodeOptionalObjectInput(
        map['diskSpec'],
        AiPersistentResourceResourcePoolDiskSpec.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      machineSpec: pulumi.decodeObjectInput(
        map['machineSpec'],
        AiPersistentResourceResourcePoolMachineSpec.fromMap,
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeString,
      ),
      usedReplicaCount: pulumi.decodeOptionalInput(
        map['usedReplicaCount'],
        pulumi.decodeString,
      ),
    );
  }
}
