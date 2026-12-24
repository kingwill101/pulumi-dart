// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_dedicated_resources.dart';

/// {@template pulumi_aiplatform_v1beta1_deployment_resource_pool_aiplatform_v1beta1_args_doc}
/// The set of arguments for DeploymentResourcePool.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_deployment_resource_pool_aiplatform_v1beta1_args_doc}
class const DeploymentResourcePoolAiplatformV1beta1Args({
  /// The underlying DedicatedResources that the DeploymentResourcePool uses.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1DedicatedResources>
  dedicatedResources,

  /// The ID to use for the DeploymentResourcePool, which will become the final component of the DeploymentResourcePool's resource name. The maximum length is 63 characters, and valid characters are `/^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$/`.
  required final pulumi.Input<String> deploymentResourcePoolId,
  final pulumi.Input<String?>? location,

  /// Immutable. The resource name of the DeploymentResourcePool. Format: `projects/{project}/locations/{location}/deploymentResourcePools/{deployment_resource_pool}`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedResources':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1DedicatedResources,
            Map<String, dynamic>
          >(dedicatedResources, (value) => value.toMap()),
      'deploymentResourcePoolId': deploymentResourcePoolId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedResources: pulumi.decodeObjectInput(
        map['dedicatedResources'],
        GoogleCloudAiplatformV1beta1DedicatedResources.fromMap,
      ),
      deploymentResourcePoolId: pulumi.decodeInput(
        map['deploymentResourcePoolId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
