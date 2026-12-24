// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_project_canonical_deployment_build_config.dart';
import 'pages_project_canonical_deployment_deployment_trigger.dart';
import 'pages_project_canonical_deployment_env_vars.dart';
import 'pages_project_canonical_deployment_latest_stage.dart';
import 'pages_project_canonical_deployment_source.dart';
import 'pages_project_canonical_deployment_stage.dart';

class const PagesProjectCanonicalDeployment({
  /// A list of alias URLs pointing to this deployment.
  final pulumi.Input<List<String>?>? aliases,

  /// Configs for the project build process.
  final pulumi.Input<PagesProjectCanonicalDeploymentBuildConfig?>? buildConfig,

  /// When the deployment was created.
  final pulumi.Input<String?>? createdOn,

  /// Info about what caused the deployment.
  final pulumi.Input<PagesProjectCanonicalDeploymentDeploymentTrigger?>?
  deploymentTrigger,

  /// Environment variables used for builds and Pages Functions.
  final pulumi.Input<Map<String, PagesProjectCanonicalDeploymentEnvVars>?>?
  envVars,

  /// Type of deploy.
  /// Available values: "preview", "production".
  final pulumi.Input<String?>? environment,

  /// Id of the deployment.
  final pulumi.Input<String?>? id,

  /// Whether the deployment was skipped.
  final pulumi.Input<bool?>? isSkipped,

  /// The status of the deployment.
  final pulumi.Input<PagesProjectCanonicalDeploymentLatestStage?>? latestStage,

  /// When the deployment was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Id of the project.
  final pulumi.Input<String?>? projectId,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  final pulumi.Input<String?>? projectName,

  /// Short Id (8 character) of the deployment.
  final pulumi.Input<String?>? shortId,

  /// Configs for the project source control.
  final pulumi.Input<PagesProjectCanonicalDeploymentSource?>? source,

  /// List of past stages.
  final pulumi.Input<List<PagesProjectCanonicalDeploymentStage>?>? stages,

  /// The live URL to view this deployment.
  final pulumi.Input<String?>? url,

  /// Whether the deployment uses functions.
  final pulumi.Input<bool?>? usesFunctions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases': ?aliases,
      'buildConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectCanonicalDeploymentBuildConfig,
            Map<String, dynamic>
          >(buildConfig, (value) => value.toMap()),
      'createdOn': ?createdOn,
      'deploymentTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectCanonicalDeploymentDeploymentTrigger,
            Map<String, dynamic>
          >(deploymentTrigger, (value) => value.toMap()),
      'envVars':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectCanonicalDeploymentEnvVars>,
            Map<String, Map<String, dynamic>>
          >(
            envVars,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectCanonicalDeploymentEnvVars,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environment': ?environment,
      'id': ?id,
      'isSkipped': ?isSkipped,
      'latestStage':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectCanonicalDeploymentLatestStage,
            Map<String, dynamic>
          >(latestStage, (value) => value.toMap()),
      'modifiedOn': ?modifiedOn,
      'projectId': ?projectId,
      'projectName': ?projectName,
      'shortId': ?shortId,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectCanonicalDeploymentSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'stages':
          ?pulumi.Input.mapOptionalInputValue<
            List<PagesProjectCanonicalDeploymentStage>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<
                  PagesProjectCanonicalDeploymentStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'url': ?url,
      'usesFunctions': ?usesFunctions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptionalInput(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      buildConfig: pulumi.decodeOptionalObjectInput(
        map['buildConfig'],
        PagesProjectCanonicalDeploymentBuildConfig.fromMap,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      deploymentTrigger: pulumi.decodeOptionalObjectInput(
        map['deploymentTrigger'],
        PagesProjectCanonicalDeploymentDeploymentTrigger.fromMap,
      ),
      envVars: pulumi.decodeOptionalInput(
        map['envVars'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectCanonicalDeploymentEnvVars.fromMap,
        ),
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isSkipped: pulumi.decodeOptionalInput(
        map['isSkipped'],
        pulumi.decodeBool,
      ),
      latestStage: pulumi.decodeOptionalObjectInput(
        map['latestStage'],
        PagesProjectCanonicalDeploymentLatestStage.fromMap,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      shortId: pulumi.decodeOptionalInput(map['shortId'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        PagesProjectCanonicalDeploymentSource.fromMap,
      ),
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(
          value,
          PagesProjectCanonicalDeploymentStage.fromMap,
        ),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      usesFunctions: pulumi.decodeOptionalInput(
        map['usesFunctions'],
        pulumi.decodeBool,
      ),
    );
  }
}
