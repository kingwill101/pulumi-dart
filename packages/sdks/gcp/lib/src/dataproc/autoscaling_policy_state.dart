// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaling_policy_basic_algorithm.dart';
import 'autoscaling_policy_secondary_worker_config.dart';
import 'autoscaling_policy_worker_config.dart';

/// Input properties used for looking up and filtering AutoscalingPolicy resources.
class const AutoscalingPolicyState({
  /// Basic algorithm for autoscaling.
  /// Structure is documented below.
  final pulumi.Input<AutoscalingPolicyBasicAlgorithm?>? basicAlgorithm,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The  location where the autoscaling policy should reside.
  /// The default value is `global`.
  final pulumi.Input<String?>? location,

  /// The "resource name" of the autoscaling policy.
  final pulumi.Input<String?>? name,

  /// The policy id. The id must contain only letters (a-z, A-Z), numbers (0-9), underscores (_),
  /// and hyphens (-). Cannot begin or end with underscore or hyphen. Must consist of between
  /// 3 and 50 characters.
  final pulumi.Input<String?>? policyId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Describes how the autoscaler will operate for secondary workers.
  /// Structure is documented below.
  final pulumi.Input<AutoscalingPolicySecondaryWorkerConfig?>?
  secondaryWorkerConfig,

  /// Describes how the autoscaler will operate for primary workers.
  /// Structure is documented below.
  final pulumi.Input<AutoscalingPolicyWorkerConfig?>? workerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAlgorithm':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscalingPolicyBasicAlgorithm,
            Map<String, dynamic>
          >(basicAlgorithm, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'location': ?location,
      'name': ?name,
      'policyId': ?policyId,
      'project': ?project,
      'secondaryWorkerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscalingPolicySecondaryWorkerConfig,
            Map<String, dynamic>
          >(secondaryWorkerConfig, (value) => value.toMap()),
      'workerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscalingPolicyWorkerConfig,
            Map<String, dynamic>
          >(workerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAlgorithm: pulumi.decodeOptionalObjectInput(
        map['basicAlgorithm'],
        AutoscalingPolicyBasicAlgorithm.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      secondaryWorkerConfig: pulumi.decodeOptionalObjectInput(
        map['secondaryWorkerConfig'],
        AutoscalingPolicySecondaryWorkerConfig.fromMap,
      ),
      workerConfig: pulumi.decodeOptionalObjectInput(
        map['workerConfig'],
        AutoscalingPolicyWorkerConfig.fromMap,
      ),
    );
  }
}
