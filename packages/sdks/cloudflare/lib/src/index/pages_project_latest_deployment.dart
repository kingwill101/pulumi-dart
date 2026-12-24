// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_project_latest_deployment_build_config.dart';
import 'pages_project_latest_deployment_deployment_trigger.dart';
import 'pages_project_latest_deployment_env_vars.dart';
import 'pages_project_latest_deployment_latest_stage.dart';
import 'pages_project_latest_deployment_source.dart';
import 'pages_project_latest_deployment_stage.dart';

class const PagesProjectLatestDeployment({
  /// A list of alias URLs pointing to this deployment.
  final pulumi.Input<List<String>?>? aliases,

  /// Configs for the project build process.
  final pulumi.Input<PagesProjectLatestDeploymentBuildConfig?>? buildConfig,

  /// When the deployment was created.
  final pulumi.Input<String?>? createdOn,

  /// Info about what caused the deployment.
  final pulumi.Input<PagesProjectLatestDeploymentDeploymentTrigger?>?
  deploymentTrigger,

  /// Environment variables used for builds and Pages Functions.
  final pulumi.Input<Map<String, PagesProjectLatestDeploymentEnvVars>?>?
  envVars,

  /// Type of deploy.
  /// Available values: "preview", "production".
  final pulumi.Input<String?>? environment,

  /// Id of the deployment.
  final pulumi.Input<String?>? id,

  /// Whether the deployment was skipped.
  final pulumi.Input<bool?>? isSkipped,

  /// The status of the deployment.
  final pulumi.Input<PagesProjectLatestDeploymentLatestStage?>? latestStage,

  /// When the deployment was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Id of the project.
  final pulumi.Input<String?>? projectId,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  final pulumi.Input<String?>? projectName,

  /// Short Id (8 character) of the deployment.
  final pulumi.Input<String?>? shortId,

  /// Configs for the project source control.
  final pulumi.Input<PagesProjectLatestDeploymentSource?>? source,

  /// List of past stages.
  final pulumi.Input<List<PagesProjectLatestDeploymentStage>?>? stages,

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
            PagesProjectLatestDeploymentBuildConfig,
            Map<String, dynamic>
          >(buildConfig, (value) => value.toMap()),
      'createdOn': ?createdOn,
      'deploymentTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectLatestDeploymentDeploymentTrigger,
            Map<String, dynamic>
          >(deploymentTrigger, (value) => value.toMap()),
      'envVars':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectLatestDeploymentEnvVars>,
            Map<String, Map<String, dynamic>>
          >(
            envVars,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectLatestDeploymentEnvVars,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environment': ?environment,
      'id': ?id,
      'isSkipped': ?isSkipped,
      'latestStage':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectLatestDeploymentLatestStage,
            Map<String, dynamic>
          >(latestStage, (value) => value.toMap()),
      'modifiedOn': ?modifiedOn,
      'projectId': ?projectId,
      'projectName': ?projectName,
      'shortId': ?shortId,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectLatestDeploymentSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'stages':
          ?pulumi.Input.mapOptionalInputValue<
            List<PagesProjectLatestDeploymentStage>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<
                  PagesProjectLatestDeploymentStage,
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
        PagesProjectLatestDeploymentBuildConfig.fromMap,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      deploymentTrigger: pulumi.decodeOptionalObjectInput(
        map['deploymentTrigger'],
        PagesProjectLatestDeploymentDeploymentTrigger.fromMap,
      ),
      envVars: pulumi.decodeOptionalInput(
        map['envVars'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectLatestDeploymentEnvVars.fromMap,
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
        PagesProjectLatestDeploymentLatestStage.fromMap,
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
        PagesProjectLatestDeploymentSource.fromMap,
      ),
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(
          value,
          PagesProjectLatestDeploymentStage.fromMap,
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
