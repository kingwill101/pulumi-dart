// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_configuration_response.dart';
import 'container_registry_with_custom_image_response.dart';
import 'system_data_response.dart';

/// Result data returned by getBuild.
class const GetBuildResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Status of the build once it has been provisioned.
  final String? buildStatus,

  /// Configuration of the build.
  final BuildConfigurationResponse? configuration,

  /// Container registry that the final image will be uploaded to.
  final ContainerRegistryWithCustomImageResponse? destinationContainerRegistry,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Endpoint from which the build logs can be streamed.
  final String? logStreamEndpoint,

  /// The name of the resource
  final String? name,

  /// Build provisioning state.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Endpoint to use to retrieve an authentication token for log streaming and uploading source code.
  final String? tokenEndpoint,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Endpoint to which the source code should be uploaded.
  final String? uploadEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'buildStatus': ?buildStatus,
      'configuration': ?configuration?.toMap(),
      'destinationContainerRegistry': ?destinationContainerRegistry?.toMap(),
      'id': ?id,
      'logStreamEndpoint': ?logStreamEndpoint,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tokenEndpoint': ?tokenEndpoint,
      'type': ?type,
      'uploadEndpoint': ?uploadEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      buildStatus: pulumi.decodeOptional(
        map['buildStatus'],
        pulumi.decodeString,
      ),
      configuration: pulumi.decodeNullableObject(
        map['configuration'],
        BuildConfigurationResponse.fromMap,
      ),
      destinationContainerRegistry: pulumi.decodeNullableObject(
        map['destinationContainerRegistry'],
        ContainerRegistryWithCustomImageResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logStreamEndpoint: pulumi.decodeOptional(
        map['logStreamEndpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tokenEndpoint: pulumi.decodeOptional(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uploadEndpoint: pulumi.decodeOptional(
        map['uploadEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
