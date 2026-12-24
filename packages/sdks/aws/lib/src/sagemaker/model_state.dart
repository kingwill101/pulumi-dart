// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_container.dart';
import 'model_inference_execution_config.dart';
import 'model_primary_container.dart';
import 'model_vpc_config.dart';

/// Input properties used for looking up and filtering Model resources.
class const ModelState({
  /// ARN assigned by AWS to this model.
  final pulumi.Input<String?>? arn,

  /// Specifies containers in the inference pipeline. If not specified, the `primaryContainer` argument is required. Fields are documented below.
  final pulumi.Input<List<ModelContainer>?>? containers,

  /// Isolates the model container. No inbound or outbound network calls can be made to or from the model container.
  final pulumi.Input<bool?>? enableNetworkIsolation,

  /// A role that SageMaker AI can assume to access model artifacts and docker images for deployment.
  final pulumi.Input<String?>? executionRoleArn,

  /// Specifies details of how containers in a multi-container endpoint are called. See Inference Execution Config.
  final pulumi.Input<ModelInferenceExecutionConfig?>? inferenceExecutionConfig,

  /// Name of the model (must be unique). If omitted, the provider will assign a random, unique name.
  final pulumi.Input<String?>? name,

  /// Primary docker image containing inference code that is used when the model is deployed for predictions.  If not specified, the `container` argument is required. Fields are documented below.
  final pulumi.Input<ModelPrimaryContainer?>? primaryContainer,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Specifies the VPC that you want your model to connect to. This configuration is used in hosting services and in batch transform. See VPC Config.
  final pulumi.Input<ModelVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ModelContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<ModelContainer, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'enableNetworkIsolation': ?enableNetworkIsolation,
      'executionRoleArn': ?executionRoleArn,
      'inferenceExecutionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ModelInferenceExecutionConfig,
            Map<String, dynamic>
          >(inferenceExecutionConfig, (value) => value.toMap()),
      'name': ?name,
      'primaryContainer':
          ?pulumi.Input.mapOptionalInputValue<
            ModelPrimaryContainer,
            Map<String, dynamic>
          >(primaryContainer, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ModelVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, ModelContainer.fromMap),
      ),
      enableNetworkIsolation: pulumi.decodeOptionalInput(
        map['enableNetworkIsolation'],
        pulumi.decodeBool,
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      inferenceExecutionConfig: pulumi.decodeOptionalObjectInput(
        map['inferenceExecutionConfig'],
        ModelInferenceExecutionConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryContainer: pulumi.decodeOptionalObjectInput(
        map['primaryContainer'],
        ModelPrimaryContainer.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        ModelVpcConfig.fromMap,
      ),
    );
  }
}
