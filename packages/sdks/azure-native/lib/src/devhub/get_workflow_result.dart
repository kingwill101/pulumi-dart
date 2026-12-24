// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_workflow_profile_response.dart';
import 'system_data_response.dart';

/// Result data returned by getWorkflow.
class const GetWorkflowResult({
  /// The name of the app.
  final String? appName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The version of the language image used for building the code in the generated dockerfile.
  final String? builderVersion,

  /// The mode of generation to be used for generating Dockerfiles.
  final String? dockerfileGenerationMode,

  /// The directory to output the generated Dockerfile to.
  final String? dockerfileOutputDirectory,

  /// The programming language used.
  final String? generationLanguage,

  /// Profile of a github workflow.
  final GitHubWorkflowProfileResponse? githubWorkflowProfile,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the image to be generated.
  final String? imageName,

  /// The tag to apply to the generated image.
  final String? imageTag,

  /// The version of the language image used for execution in the generated dockerfile.
  final String? languageVersion,

  /// The geo-location where the resource lives
  final String? location,

  /// The mode of generation to be used for generating Manifest.
  final String? manifestGenerationMode,

  /// The directory to output the generated manifests to.
  final String? manifestOutputDirectory,

  /// Determines the type of manifests to be generated.
  final String? manifestType,

  /// The name of the resource
  final String? name,

  /// The namespace to deploy the application to.
  final String? namespace,

  /// The port the application is exposed on.
  final String? port,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': ?appName,
      'azureApiVersion': ?azureApiVersion,
      'builderVersion': ?builderVersion,
      'dockerfileGenerationMode': ?dockerfileGenerationMode,
      'dockerfileOutputDirectory': ?dockerfileOutputDirectory,
      'generationLanguage': ?generationLanguage,
      'githubWorkflowProfile': ?githubWorkflowProfile?.toMap(),
      'id': ?id,
      'imageName': ?imageName,
      'imageTag': ?imageTag,
      'languageVersion': ?languageVersion,
      'location': ?location,
      'manifestGenerationMode': ?manifestGenerationMode,
      'manifestOutputDirectory': ?manifestOutputDirectory,
      'manifestType': ?manifestType,
      'name': ?name,
      'namespace': ?namespace,
      'port': ?port,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeOptional(map['appName'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      builderVersion: pulumi.decodeOptional(
        map['builderVersion'],
        pulumi.decodeString,
      ),
      dockerfileGenerationMode: pulumi.decodeOptional(
        map['dockerfileGenerationMode'],
        pulumi.decodeString,
      ),
      dockerfileOutputDirectory: pulumi.decodeOptional(
        map['dockerfileOutputDirectory'],
        pulumi.decodeString,
      ),
      generationLanguage: pulumi.decodeOptional(
        map['generationLanguage'],
        pulumi.decodeString,
      ),
      githubWorkflowProfile: pulumi.decodeNullableObject(
        map['githubWorkflowProfile'],
        GitHubWorkflowProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageName: pulumi.decodeOptional(map['imageName'], pulumi.decodeString),
      imageTag: pulumi.decodeOptional(map['imageTag'], pulumi.decodeString),
      languageVersion: pulumi.decodeOptional(
        map['languageVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      manifestGenerationMode: pulumi.decodeOptional(
        map['manifestGenerationMode'],
        pulumi.decodeString,
      ),
      manifestOutputDirectory: pulumi.decodeOptional(
        map['manifestOutputDirectory'],
        pulumi.decodeString,
      ),
      manifestType: pulumi.decodeOptional(
        map['manifestType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptional(map['namespace'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
