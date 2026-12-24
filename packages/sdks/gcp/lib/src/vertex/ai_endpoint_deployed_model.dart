// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_endpoint_deployed_model_automatic_resource.dart';
import 'ai_endpoint_deployed_model_dedicated_resource.dart';
import 'ai_endpoint_deployed_model_private_endpoint.dart';

class const AiEndpointDeployedModel({
  /// (Output)
  /// A description of resources that to large degree are decided by Vertex AI, and require only a modest additional configuration.
  /// Structure is documented below.
  final pulumi.Input<List<AiEndpointDeployedModelAutomaticResource>?>?
  automaticResources,

  /// (Output)
  /// Output only. Timestamp when the DeployedModel was created.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// A description of resources that are dedicated to the DeployedModel, and that need a higher degree of manual configuration.
  /// Structure is documented below.
  final pulumi.Input<List<AiEndpointDeployedModelDedicatedResource>?>?
  dedicatedResources,

  /// Required. The display name of the Endpoint. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// These logs are like standard server access logs, containing information like timestamp and latency for each prediction request. Note that Stackdriver logs may incur a cost, especially if your project receives prediction requests at a high queries per second rate (QPS). Estimate your costs before enabling this option.
  final pulumi.Input<bool?>? enableAccessLogging,

  /// (Output)
  /// If true, the container of the DeployedModel instances will send `stderr` and `stdout` streams to Stackdriver Logging. Only supported for custom-trained Models and AutoML Tabular Models.
  final pulumi.Input<bool?>? enableContainerLogging,

  /// (Output)
  /// The ID of the DeployedModel. If not provided upon deployment, Vertex AI will generate a value for this ID. This value should be 1-10 characters, and valid characters are /[0-9]/.
  final pulumi.Input<String?>? id,

  /// (Output)
  /// The name of the Model that this is the deployment of. Note that the Model may be in a different location than the DeployedModel's Endpoint.
  final pulumi.Input<String?>? model,

  /// (Output)
  /// Output only. The version ID of the model that is deployed.
  final pulumi.Input<String?>? modelVersionId,

  /// (Output)
  /// Output only. Provide paths for users to send predict/explain/health requests directly to the deployed model services running on Cloud via private services access. This field is populated if network is configured.
  /// Structure is documented below.
  final pulumi.Input<List<AiEndpointDeployedModelPrivateEndpoint>?>?
  privateEndpoints,

  /// (Output)
  /// The service account that the DeployedModel's container runs as. Specify the email address of the service account. If this service account is not specified, the container runs as a service account that doesn't have access to the resource project. Users deploying the Model must have the `iam.serviceAccounts.actAs` permission on this service account.
  final pulumi.Input<String?>? serviceAccount,

  /// (Output)
  /// The resource name of the shared DeploymentResourcePool to deploy on. Format: projects/{project}/locations/{location}/deploymentResourcePools/{deployment_resource_pool}
  final pulumi.Input<String?>? sharedResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiEndpointDeployedModelAutomaticResource>,
            List<Map<String, dynamic>>
          >(
            automaticResources,
            (value) =>
                pulumi.Input.encodeList<
                  AiEndpointDeployedModelAutomaticResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'dedicatedResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiEndpointDeployedModelDedicatedResource>,
            List<Map<String, dynamic>>
          >(
            dedicatedResources,
            (value) =>
                pulumi.Input.encodeList<
                  AiEndpointDeployedModelDedicatedResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayName': ?displayName,
      'enableAccessLogging': ?enableAccessLogging,
      'enableContainerLogging': ?enableContainerLogging,
      'id': ?id,
      'model': ?model,
      'modelVersionId': ?modelVersionId,
      'privateEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiEndpointDeployedModelPrivateEndpoint>,
            List<Map<String, dynamic>>
          >(
            privateEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  AiEndpointDeployedModelPrivateEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccount': ?serviceAccount,
      'sharedResources': ?sharedResources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticResources: pulumi.decodeOptionalInput(
        map['automaticResources'],
        (value) => pulumi.decodeObjectList(
          value,
          AiEndpointDeployedModelAutomaticResource.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dedicatedResources: pulumi.decodeOptionalInput(
        map['dedicatedResources'],
        (value) => pulumi.decodeObjectList(
          value,
          AiEndpointDeployedModelDedicatedResource.fromMap,
        ),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableAccessLogging: pulumi.decodeOptionalInput(
        map['enableAccessLogging'],
        pulumi.decodeBool,
      ),
      enableContainerLogging: pulumi.decodeOptionalInput(
        map['enableContainerLogging'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      modelVersionId: pulumi.decodeOptionalInput(
        map['modelVersionId'],
        pulumi.decodeString,
      ),
      privateEndpoints: pulumi.decodeOptionalInput(
        map['privateEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          AiEndpointDeployedModelPrivateEndpoint.fromMap,
        ),
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      sharedResources: pulumi.decodeOptionalInput(
        map['sharedResources'],
        pulumi.decodeString,
      ),
    );
  }
}
