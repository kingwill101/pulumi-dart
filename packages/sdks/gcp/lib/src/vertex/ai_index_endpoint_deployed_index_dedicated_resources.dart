// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_index_endpoint_deployed_index_dedicated_resources_machine_spec.dart';

class const AiIndexEndpointDeployedIndexDedicatedResources({
  /// The minimum number of replicas this DeployedModel will be always deployed on.
  /// Structure is documented below.
  required final pulumi.Input<
    AiIndexEndpointDeployedIndexDedicatedResourcesMachineSpec
  >
  machineSpec,

  /// The maximum number of replicas this DeployedModel may be deployed on when the traffic against it increases. If maxReplicaCount is not set, the default value is minReplicaCount
  final pulumi.Input<int?>? maxReplicaCount,

  /// The minimum number of machine replicas this DeployedModel will be always deployed on. This value must be greater than or equal to 1.
  required final pulumi.Input<int> minReplicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineSpec':
          pulumi.Input.mapInputValue<
            AiIndexEndpointDeployedIndexDedicatedResourcesMachineSpec,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'maxReplicaCount': ?maxReplicaCount,
      'minReplicaCount': minReplicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineSpec: pulumi.decodeObjectInput(
        map['machineSpec'],
        AiIndexEndpointDeployedIndexDedicatedResourcesMachineSpec.fromMap,
      ),
      maxReplicaCount: pulumi.decodeOptionalInput(
        map['maxReplicaCount'],
        pulumi.decodeInt,
      ),
      minReplicaCount: pulumi.decodeInput(
        map['minReplicaCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
