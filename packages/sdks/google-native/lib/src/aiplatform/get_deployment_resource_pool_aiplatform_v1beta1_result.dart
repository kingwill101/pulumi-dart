// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_dedicated_resources_response.dart';

/// Result data returned by getDeploymentResourcePool.
class const GetDeploymentResourcePoolAiplatformV1beta1Result({
  /// Timestamp when this DeploymentResourcePool was created.
  final String? createTime,

  /// The underlying DedicatedResources that the DeploymentResourcePool uses.
  final GoogleCloudAiplatformV1beta1DedicatedResourcesResponse?
  dedicatedResources,

  /// Immutable. The resource name of the DeploymentResourcePool. Format: `projects/{project}/locations/{location}/deploymentResourcePools/{deployment_resource_pool}`
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dedicatedResources': ?dedicatedResources?.toMap(),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dedicatedResources: pulumi.decodeNullableObject(
        map['dedicatedResources'],
        GoogleCloudAiplatformV1beta1DedicatedResourcesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
