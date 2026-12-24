// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_component_deployment_config.dart';
import 'inference_component_runtime_config.dart';
import 'inference_component_specification.dart';
import 'inference_component_timeouts.dart';

/// {@template pulumi_sagemaker_inference_component_inference_component_args_doc}
/// The set of arguments for InferenceComponent.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_inference_component_inference_component_args_doc}
class const InferenceComponentArgs({
  /// Deployment configuration for the inference component, which controls the rollout strategy and rollback behavior. This directive applies only when the inference component is **updated** — the `CreateInferenceComponent` API does not accept it, so it has no effect on initial creation. It is not returned by the API and is therefore not refreshed into state or verified on import. See `deploymentConfig` Block.
  final pulumi.Input<InferenceComponentDeploymentConfig?>? deploymentConfig,

  /// Name of an existing endpoint where you host the inference component.
  required final pulumi.Input<String> endpointName,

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

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<InferenceComponentTimeouts?>? timeouts,

  /// Name of an existing production variant where you host the inference component. Required for a standard inference component; must be omitted for an adapter inference component (one that sets `baseInferenceComponentName`).
  final pulumi.Input<String?>? variantName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceComponentDeploymentConfig,
            Map<String, dynamic>
          >(deploymentConfig, (value) => value.toMap()),
      'endpointName': endpointName,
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
      'tags': ?tags,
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
      deploymentConfig: pulumi.decodeOptionalObjectInput(
        map['deploymentConfig'],
        InferenceComponentDeploymentConfig.fromMap,
      ),
      endpointName: pulumi.decodeInput(
        map['endpointName'],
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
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
