// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_autoscaling_algorithm_response_dataproc_v1beta2.dart';
import 'instance_group_autoscaling_policy_config_response_dataproc_v1beta2.dart';

/// Result data returned by getAutoscalingPolicy.
class const GetAutoscalingPolicyDataprocV1beta2Result({
  final BasicAutoscalingAlgorithmResponseDataprocV1beta2? basicAlgorithm,

  /// The "resource name" of the autoscaling policy, as described in https://cloud.google.com/apis/design/resource_names. For projects.regions.autoscalingPolicies, the resource name of the policy has the following format: projects/{project_id}/regions/{region}/autoscalingPolicies/{policy_id} For projects.locations.autoscalingPolicies, the resource name of the policy has the following format: projects/{project_id}/locations/{location}/autoscalingPolicies/{policy_id}
  final String? name,

  /// Optional. Describes how the autoscaler will operate for secondary workers.
  final InstanceGroupAutoscalingPolicyConfigResponseDataprocV1beta2?
  secondaryWorkerConfig,

  /// Describes how the autoscaler will operate for primary workers.
  final InstanceGroupAutoscalingPolicyConfigResponseDataprocV1beta2?
  workerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAlgorithm': ?basicAlgorithm?.toMap(),
      'name': ?name,
      'secondaryWorkerConfig': ?secondaryWorkerConfig?.toMap(),
      'workerConfig': ?workerConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAlgorithm: pulumi.decodeNullableObject(
        map['basicAlgorithm'],
        BasicAutoscalingAlgorithmResponseDataprocV1beta2.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      secondaryWorkerConfig: pulumi.decodeNullableObject(
        map['secondaryWorkerConfig'],
        InstanceGroupAutoscalingPolicyConfigResponseDataprocV1beta2.fromMap,
      ),
      workerConfig: pulumi.decodeNullableObject(
        map['workerConfig'],
        InstanceGroupAutoscalingPolicyConfigResponseDataprocV1beta2.fromMap,
      ),
    );
  }
}
