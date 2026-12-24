// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_workflow_profile.dart';

/// {@template pulumi_devhub_workflow_args_doc}
/// The set of arguments for Workflow.
/// {@endtemplate}
/// {@macro pulumi_devhub_workflow_args_doc}
class const WorkflowArgs({
  /// The name of the app.
  final pulumi.Input<String?>? appName,

  /// The version of the language image used for building the code in the generated dockerfile.
  final pulumi.Input<String?>? builderVersion,

  /// The mode of generation to be used for generating Dockerfiles.
  final pulumi.Input<dynamic>? dockerfileGenerationMode,

  /// The directory to output the generated Dockerfile to.
  final pulumi.Input<String?>? dockerfileOutputDirectory,

  /// The programming language used.
  final pulumi.Input<dynamic>? generationLanguage,

  /// Profile of a github workflow.
  final pulumi.Input<GitHubWorkflowProfile?>? githubWorkflowProfile,

  /// The name of the image to be generated.
  final pulumi.Input<String?>? imageName,

  /// The tag to apply to the generated image.
  final pulumi.Input<String?>? imageTag,

  /// The version of the language image used for execution in the generated dockerfile.
  final pulumi.Input<String?>? languageVersion,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The mode of generation to be used for generating Manifest.
  final pulumi.Input<dynamic>? manifestGenerationMode,

  /// The directory to output the generated manifests to.
  final pulumi.Input<String?>? manifestOutputDirectory,

  /// Determines the type of manifests to be generated.
  final pulumi.Input<dynamic>? manifestType,

  /// The namespace to deploy the application to.
  final pulumi.Input<String?>? namespace,

  /// The port the application is exposed on.
  final pulumi.Input<String?>? port,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the workflow resource.
  final pulumi.Input<String?>? workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': ?appName,
      'builderVersion': ?builderVersion,
      'dockerfileGenerationMode': ?dockerfileGenerationMode,
      'dockerfileOutputDirectory': ?dockerfileOutputDirectory,
      'generationLanguage': ?generationLanguage,
      'githubWorkflowProfile':
          ?pulumi.Input.mapOptionalInputValue<
            GitHubWorkflowProfile,
            Map<String, dynamic>
          >(githubWorkflowProfile, (value) => value.toMap()),
      'imageName': ?imageName,
      'imageTag': ?imageTag,
      'languageVersion': ?languageVersion,
      'location': ?location,
      'manifestGenerationMode': ?manifestGenerationMode,
      'manifestOutputDirectory': ?manifestOutputDirectory,
      'manifestType': ?manifestType,
      'namespace': ?namespace,
      'port': ?port,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'workflowName': ?workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeOptionalInput(map['appName'], pulumi.decodeString),
      builderVersion: pulumi.decodeOptionalInput(
        map['builderVersion'],
        pulumi.decodeString,
      ),
      dockerfileGenerationMode: pulumi.decodeOptionalInput(
        map['dockerfileGenerationMode'],
        (value) => value,
      ),
      dockerfileOutputDirectory: pulumi.decodeOptionalInput(
        map['dockerfileOutputDirectory'],
        pulumi.decodeString,
      ),
      generationLanguage: pulumi.decodeOptionalInput(
        map['generationLanguage'],
        (value) => value,
      ),
      githubWorkflowProfile: pulumi.decodeOptionalObjectInput(
        map['githubWorkflowProfile'],
        GitHubWorkflowProfile.fromMap,
      ),
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      imageTag: pulumi.decodeOptionalInput(
        map['imageTag'],
        pulumi.decodeString,
      ),
      languageVersion: pulumi.decodeOptionalInput(
        map['languageVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      manifestGenerationMode: pulumi.decodeOptionalInput(
        map['manifestGenerationMode'],
        (value) => value,
      ),
      manifestOutputDirectory: pulumi.decodeOptionalInput(
        map['manifestOutputDirectory'],
        pulumi.decodeString,
      ),
      manifestType: pulumi.decodeOptionalInput(
        map['manifestType'],
        (value) => value,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workflowName: pulumi.decodeOptionalInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
