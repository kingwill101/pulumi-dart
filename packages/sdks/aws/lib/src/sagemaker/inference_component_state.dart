// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_component_deployment_config.dart';
import 'inference_component_runtime_config.dart';
import 'inference_component_specification.dart';
import 'inference_component_timeouts.dart';

/// Input properties used for looking up and filtering InferenceComponent resources.
class const InferenceComponentState({
  /// ARN of the inference component.
  final pulumi.Input<String?>? arn,

  /// Time when the inference component was created.
  final pulumi.Input<String?>? creationTime,

  /// Deployment configuration for the inference component, which controls the rollout strategy and rollback behavior. This directive applies only when the inference component is **updated** — the `CreateInferenceComponent` API does not accept it, so it has no effect on initial creation. It is not returned by the API and is therefore not refreshed into state or verified on import. See `deploymentConfig` Block.
  final pulumi.Input<InferenceComponentDeploymentConfig?>? deploymentConfig,

  /// ARN of the endpoint that hosts the inference component.
  final pulumi.Input<String?>? endpointArn,

  /// Name of an existing endpoint where you host the inference component.
  final pulumi.Input<String?>? endpointName,

  /// If the inference component status is `Failed`, the reason for the failure.
  final pulumi.Input<String?>? failureReason,

  /// Time when the inference component was last updated.
  final pulumi.Input<String?>? lastModifiedTime,

  /// Unique name to assign to the inference component.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Runtime settings for a model that is deployed with an inference component. See `runtimeConfig` Block.
  final pulumi.Input<InferenceComponentRuntimeConfig?>? runtimeConfig,

  /// Details about the resources to deploy with this inference component. Exactly one of `specification` or `specifications` must be configured. See `specification` and `specifications` Block.
  final pulumi.Input<InferenceComponentSpecification?>? specification,

  /// List of specification objects for the inference component, one per instance type. At least two blocks are required; configure `specification` instead to deploy to a single instance type. Exactly one of `specification` or `specifications` must be configured. See `specification` and `specifications` Block.
  final pulumi.Input<List<InferenceComponentSpecification>?>? specifications,

  /// Status of the inference component (e.g., `InService`, `Creating`, `Updating`, `Failed`, `Deleting`).
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<InferenceComponentTimeouts?>? timeouts,

  /// Name of an existing production variant where you host the inference component. Required for a standard inference component; must be omitted for an adapter inference component (one that sets `baseInferenceComponentName`).
  final pulumi.Input<String?>? variantName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'deploymentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceComponentDeploymentConfig,
            Map<String, dynamic>
          >(deploymentConfig, (value) => value.toMap()),
      'endpointArn': ?endpointArn,
      'endpointName': ?endpointName,
      'failureReason': ?failureReason,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'region': ?region,
      'runtimeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceComponentRuntimeConfig,
            Map<String, dynamic>
          >(runtimeConfig, (value) => value.toMap()),
      'specification':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceComponentSpecification,
            Map<String, dynamic>
          >(specification, (value) => value.toMap()),
      'specifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<InferenceComponentSpecification>,
            List<Map<String, dynamic>>
          >(
            specifications,
            (value) =>
                pulumi.Input.encodeList<
                  InferenceComponentSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceComponentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'variantName': ?variantName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      deploymentConfig: pulumi.decodeOptionalObjectInput(
        map['deploymentConfig'],
        InferenceComponentDeploymentConfig.fromMap,
      ),
      endpointArn: pulumi.decodeOptionalInput(
        map['endpointArn'],
        pulumi.decodeString,
      ),
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      runtimeConfig: pulumi.decodeOptionalObjectInput(
        map['runtimeConfig'],
        InferenceComponentRuntimeConfig.fromMap,
      ),
      specification: pulumi.decodeOptionalObjectInput(
        map['specification'],
        InferenceComponentSpecification.fromMap,
      ),
      specifications: pulumi.decodeOptionalInput(
        map['specifications'],
        (value) => pulumi.decodeObjectList(
          value,
          InferenceComponentSpecification.fromMap,
        ),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        InferenceComponentTimeouts.fromMap,
      ),
      variantName: pulumi.decodeOptionalInput(
        map['variantName'],
        pulumi.decodeString,
      ),
    );
  }
}
