// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_endpoint_with_model_garden_deployment_model_config_container_spec.dart';

class const AiEndpointWithModelGardenDeploymentModelConfig({
  /// Whether the user accepts the End User License Agreement (EULA)
  /// for the model.
  final pulumi.Input<bool?>? acceptEula,

  /// Specification of a container for serving predictions. Some fields in this
  /// message correspond to fields in the [Kubernetes Container v1 core
  /// specification](https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.23/#container-v1-core).
  /// Structure is documented below.
  final pulumi.Input<
    AiEndpointWithModelGardenDeploymentModelConfigContainerSpec?
  >?
  containerSpec,

  /// The Hugging Face read access token used to access the model
  /// artifacts of gated models.
  final pulumi.Input<String?>? huggingFaceAccessToken,

  /// If true, the model will deploy with a cached version instead of directly
  /// downloading the model artifacts from Hugging Face. This is suitable for
  /// VPC-SC users with limited internet access.
  final pulumi.Input<bool?>? huggingFaceCacheEnabled,

  /// The user-specified display name of the uploaded model. If not
  /// set, a default name will be used.
  final pulumi.Input<String?>? modelDisplayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptEula': ?acceptEula,
      'containerSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiEndpointWithModelGardenDeploymentModelConfigContainerSpec,
            Map<String, dynamic>
          >(containerSpec, (value) => value.toMap()),
      'huggingFaceAccessToken': ?huggingFaceAccessToken,
      'huggingFaceCacheEnabled': ?huggingFaceCacheEnabled,
      'modelDisplayName': ?modelDisplayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptEula: pulumi.decodeOptionalInput(
        map['acceptEula'],
        pulumi.decodeBool,
      ),
      containerSpec: pulumi.decodeOptionalObjectInput(
        map['containerSpec'],
        AiEndpointWithModelGardenDeploymentModelConfigContainerSpec.fromMap,
      ),
      huggingFaceAccessToken: pulumi.decodeOptionalInput(
        map['huggingFaceAccessToken'],
        pulumi.decodeString,
      ),
      huggingFaceCacheEnabled: pulumi.decodeOptionalInput(
        map['huggingFaceCacheEnabled'],
        pulumi.decodeBool,
      ),
      modelDisplayName: pulumi.decodeOptionalInput(
        map['modelDisplayName'],
        pulumi.decodeString,
      ),
    );
  }
}
