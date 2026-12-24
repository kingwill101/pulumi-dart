// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Build properties for the static site.
class const StaticSiteBuildPropertiesResponse({
  /// A custom command to run during deployment of the Azure Functions API application.
  final pulumi.Input<String?>? apiBuildCommand,

  /// The path to the api code within the repository.
  final pulumi.Input<String?>? apiLocation,

  /// Deprecated: The path of the app artifacts after building (deprecated in favor of OutputLocation)
  final pulumi.Input<String?>? appArtifactLocation,

  /// A custom command to run during deployment of the static content application.
  final pulumi.Input<String?>? appBuildCommand,

  /// The path to the app code within the repository.
  final pulumi.Input<String?>? appLocation,

  /// Github Action secret name override.
  final pulumi.Input<String?>? githubActionSecretNameOverride,

  /// The output path of the app after building.
  final pulumi.Input<String?>? outputLocation,

  /// Skip Github Action workflow generation.
  final pulumi.Input<bool?>? skipGithubActionWorkflowGeneration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiBuildCommand': ?apiBuildCommand,
      'apiLocation': ?apiLocation,
      'appArtifactLocation': ?appArtifactLocation,
      'appBuildCommand': ?appBuildCommand,
      'appLocation': ?appLocation,
      'githubActionSecretNameOverride': ?githubActionSecretNameOverride,
      'outputLocation': ?outputLocation,
      'skipGithubActionWorkflowGeneration': ?skipGithubActionWorkflowGeneration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiBuildCommand: pulumi.decodeOptionalInput(
        map['apiBuildCommand'],
        pulumi.decodeString,
      ),
      apiLocation: pulumi.decodeOptionalInput(
        map['apiLocation'],
        pulumi.decodeString,
      ),
      appArtifactLocation: pulumi.decodeOptionalInput(
        map['appArtifactLocation'],
        pulumi.decodeString,
      ),
      appBuildCommand: pulumi.decodeOptionalInput(
        map['appBuildCommand'],
        pulumi.decodeString,
      ),
      appLocation: pulumi.decodeOptionalInput(
        map['appLocation'],
        pulumi.decodeString,
      ),
      githubActionSecretNameOverride: pulumi.decodeOptionalInput(
        map['githubActionSecretNameOverride'],
        pulumi.decodeString,
      ),
      outputLocation: pulumi.decodeOptionalInput(
        map['outputLocation'],
        pulumi.decodeString,
      ),
      skipGithubActionWorkflowGeneration: pulumi.decodeOptionalInput(
        map['skipGithubActionWorkflowGeneration'],
        pulumi.decodeBool,
      ),
    );
  }
}
