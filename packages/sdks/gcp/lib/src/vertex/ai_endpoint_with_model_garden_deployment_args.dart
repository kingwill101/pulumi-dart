// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_endpoint_with_model_garden_deployment_deploy_config.dart';
import 'ai_endpoint_with_model_garden_deployment_endpoint_config.dart';
import 'ai_endpoint_with_model_garden_deployment_model_config.dart';

/// {@template pulumi_vertex_ai_endpoint_with_model_garden_deployment_ai_endpoint_with_model_garden_deployment_args_doc}
/// The set of arguments for AiEndpointWithModelGardenDeployment.
/// {@endtemplate}
/// {@macro pulumi_vertex_ai_endpoint_with_model_garden_deployment_ai_endpoint_with_model_garden_deployment_args_doc}
class const AiEndpointWithModelGardenDeploymentArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The deploy config to use for the deployment.
  /// Structure is documented below.
  final pulumi.Input<AiEndpointWithModelGardenDeploymentDeployConfig?>?
  deployConfig,

  /// The endpoint config to use for the deployment.
  /// Structure is documented below.
  final pulumi.Input<AiEndpointWithModelGardenDeploymentEndpointConfig?>?
  endpointConfig,

  /// The Hugging Face model to deploy.
  /// Format: Hugging Face model ID like `google/gemma-2-2b-it`.
  final pulumi.Input<String?>? huggingFaceModelId,

  /// Resource ID segment making up resource `location`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The model config to use for the deployment.
  /// Structure is documented below.
  final pulumi.Input<AiEndpointWithModelGardenDeploymentModelConfig?>?
  modelConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Model Garden model to deploy.
  /// Format:
  /// `publishers/{publisher}/models/{publisher_model}@{version_id}`, or
  /// `publishers/hf-{hugging-face-author}/models/{hugging-face-model-name}@001`.
  final pulumi.Input<String?>? publisherModelName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'deployConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiEndpointWithModelGardenDeploymentDeployConfig,
            Map<String, dynamic>
          >(deployConfig, (value) => value.toMap()),
      'endpointConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiEndpointWithModelGardenDeploymentEndpointConfig,
            Map<String, dynamic>
          >(endpointConfig, (value) => value.toMap()),
      'huggingFaceModelId': ?huggingFaceModelId,
      'location': location,
      'modelConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiEndpointWithModelGardenDeploymentModelConfig,
            Map<String, dynamic>
          >(modelConfig, (value) => value.toMap()),
      'project': ?project,
      'publisherModelName': ?publisherModelName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deployConfig: pulumi.decodeOptionalObjectInput(
        map['deployConfig'],
        AiEndpointWithModelGardenDeploymentDeployConfig.fromMap,
      ),
      endpointConfig: pulumi.decodeOptionalObjectInput(
        map['endpointConfig'],
        AiEndpointWithModelGardenDeploymentEndpointConfig.fromMap,
      ),
      huggingFaceModelId: pulumi.decodeOptionalInput(
        map['huggingFaceModelId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      modelConfig: pulumi.decodeOptionalObjectInput(
        map['modelConfig'],
        AiEndpointWithModelGardenDeploymentModelConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publisherModelName: pulumi.decodeOptionalInput(
        map['publisherModelName'],
        pulumi.decodeString,
      ),
    );
  }
}
