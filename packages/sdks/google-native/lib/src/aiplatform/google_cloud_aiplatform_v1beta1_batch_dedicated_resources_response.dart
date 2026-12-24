// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_machine_spec_response.dart';

/// A description of resources that are used for performing batch operations, are dedicated to a Model, and need manual configuration.
class const GoogleCloudAiplatformV1beta1BatchDedicatedResourcesResponse({
  /// Immutable. The specification of a single machine.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1MachineSpecResponse>
  machineSpec,

  /// Immutable. The maximum number of machine replicas the batch operation may be scaled to. The default value is 10.
  required final pulumi.Input<int> maxReplicaCount,

  /// Immutable. The number of machine replicas used at the start of the batch operation. If not set, Vertex AI decides starting number, not greater than max_replica_count
  required final pulumi.Input<int> startingReplicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1MachineSpecResponse,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'maxReplicaCount': maxReplicaCount,
      'startingReplicaCount': startingReplicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineSpec: pulumi.decodeObjectInput(
        map['machineSpec'],
        GoogleCloudAiplatformV1beta1MachineSpecResponse.fromMap,
      ),
      maxReplicaCount: pulumi.decodeInput(
        map['maxReplicaCount'],
        pulumi.decodeInt,
      ),
      startingReplicaCount: pulumi.decodeInput(
        map['startingReplicaCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
