// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_deployed_model_response.dart';
import 'google_cloud_aiplatform_v1beta1_encryption_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_predict_request_response_logging_config_response.dart';

/// Result data returned by getEndpoint.
class const GetEndpointAiplatformV1beta1Result({
  /// Timestamp when this Endpoint was created.
  final String? createTime,

  /// The models deployed in this Endpoint. To add or remove DeployedModels use EndpointService.DeployModel and EndpointService.UndeployModel respectively.
  final List<GoogleCloudAiplatformV1beta1DeployedModelResponse>? deployedModels,

  /// The description of the Endpoint.
  final String? description,

  /// The display name of the Endpoint. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  final String? displayName,

  /// Deprecated: If true, expose the Endpoint via private service connect. Only one of the fields, network or enable_private_service_connect, can be set.
  final bool? enablePrivateServiceConnect,

  /// Customer-managed encryption key spec for an Endpoint. If set, this Endpoint and all sub-resources of this Endpoint will be secured by this key.
  final GoogleCloudAiplatformV1beta1EncryptionSpecResponse? encryptionSpec,

  /// Used to perform consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final String? etag,

  /// The labels with user-defined metadata to organize your Endpoints. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final Map<String, String>? labels,

  /// Resource name of the Model Monitoring job associated with this Endpoint if monitoring is enabled by JobService.CreateModelDeploymentMonitoringJob. Format: `projects/{project}/locations/{location}/modelDeploymentMonitoringJobs/{model_deployment_monitoring_job}`
  final String? modelDeploymentMonitoringJob,

  /// The resource name of the Endpoint.
  final String? name,

  /// Optional. The full name of the Google Compute Engine [network](https://cloud.google.com//compute/docs/networks-and-firewalls#networks) to which the Endpoint should be peered. Private services access must already be configured for the network. If left unspecified, the Endpoint is not peered with any network. Only one of the fields, network or enable_private_service_connect, can be set. [Format](https://cloud.google.com/compute/docs/reference/rest/v1/networks/insert): `projects/{project}/global/networks/{network}`. Where `{project}` is a project number, as in `12345`, and `{network}` is network name.
  final String? network,

  /// Configures the request-response logging for online prediction.
  final GoogleCloudAiplatformV1beta1PredictRequestResponseLoggingConfigResponse?
  predictRequestResponseLoggingConfig,

  /// A map from a DeployedModel's ID to the percentage of this Endpoint's traffic that should be forwarded to that DeployedModel. If a DeployedModel's ID is not listed in this map, then it receives no traffic. The traffic percentage values must add up to 100, or map must be empty if the Endpoint is to not accept any traffic at a moment.
  final Map<String, String>? trafficSplit,

  /// Timestamp when this Endpoint was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deployedModels': ?switch (deployedModels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAiplatformV1beta1DeployedModelResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'displayName': ?displayName,
      'enablePrivateServiceConnect': ?enablePrivateServiceConnect,
      'encryptionSpec': ?encryptionSpec?.toMap(),
      'etag': ?etag,
      'labels': ?labels,
      'modelDeploymentMonitoringJob': ?modelDeploymentMonitoringJob,
      'name': ?name,
      'network': ?network,
      'predictRequestResponseLoggingConfig':
          ?predictRequestResponseLoggingConfig?.toMap(),
      'trafficSplit': ?trafficSplit,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deployedModels: pulumi.decodeOptional(
        map['deployedModels'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1DeployedModelResponse.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enablePrivateServiceConnect: pulumi.decodeOptional(
        map['enablePrivateServiceConnect'],
        pulumi.decodeBool,
      ),
      encryptionSpec: pulumi.decodeNullableObject(
        map['encryptionSpec'],
        GoogleCloudAiplatformV1beta1EncryptionSpecResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      modelDeploymentMonitoringJob: pulumi.decodeOptional(
        map['modelDeploymentMonitoringJob'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      predictRequestResponseLoggingConfig: pulumi.decodeNullableObject(
        map['predictRequestResponseLoggingConfig'],
        GoogleCloudAiplatformV1beta1PredictRequestResponseLoggingConfigResponse
            .fromMap,
      ),
      trafficSplit: pulumi.decodeOptional(
        map['trafficSplit'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
