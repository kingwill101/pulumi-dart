// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_projects_result_latest_deployment_build_config.dart';
import 'get_pages_projects_result_latest_deployment_deployment_trigger.dart';
import 'get_pages_projects_result_latest_deployment_env_vars.dart';
import 'get_pages_projects_result_latest_deployment_latest_stage.dart';
import 'get_pages_projects_result_latest_deployment_source.dart';
import 'get_pages_projects_result_latest_deployment_stage.dart';

class const GetPagesProjectsResultLatestDeployment({
  /// A list of alias URLs pointing to this deployment.
  required final pulumi.Input<List<String>> aliases,

  /// Configs for the project build process.
  required final pulumi.Input<GetPagesProjectsResultLatestDeploymentBuildConfig>
  buildConfig,

  /// When the deployment was created.
  required final pulumi.Input<String> createdOn,

  /// Info about what caused the deployment.
  required final pulumi.Input<
    GetPagesProjectsResultLatestDeploymentDeploymentTrigger
  >
  deploymentTrigger,

  /// Environment variables used for builds and Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectsResultLatestDeploymentEnvVars>
  >
  envVars,

  /// Type of deploy.
  /// Available values: "preview", "production".
  required final pulumi.Input<String> environment,

  /// Id of the deployment.
  required final pulumi.Input<String> id,

  /// Whether the deployment was skipped.
  required final pulumi.Input<bool> isSkipped,

  /// The status of the deployment.
  required final pulumi.Input<GetPagesProjectsResultLatestDeploymentLatestStage>
  latestStage,

  /// When the deployment was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// Id of the project.
  required final pulumi.Input<String> projectId,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  required final pulumi.Input<String> projectName,

  /// Short Id (8 character) of the deployment.
  required final pulumi.Input<String> shortId,

  /// Why the deployment was skipped.
  /// Available values: "commit*message", "preview*deployments*disabled", "production*deployments*disabled", "path*config", "branch*config", "pages*to*workers*conversion", "superseded*queued*build".
  required final pulumi.Input<String> skipReason,

  /// Configs for the project source control.
  required final pulumi.Input<GetPagesProjectsResultLatestDeploymentSource>
  source,

  /// List of past stages.
  required final pulumi.Input<List<GetPagesProjectsResultLatestDeploymentStage>>
  stages,

  /// The live URL to view this deployment.
  required final pulumi.Input<String> url,

  /// Whether the deployment uses functions.
  required final pulumi.Input<bool> usesFunctions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases': aliases,
      'buildConfig':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultLatestDeploymentBuildConfig,
            Map<String, dynamic>
          >(buildConfig, (value) => value.toMap()),
      'createdOn': createdOn,
      'deploymentTrigger':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultLatestDeploymentDeploymentTrigger,
            Map<String, dynamic>
          >(deploymentTrigger, (value) => value.toMap()),
      'envVars':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectsResultLatestDeploymentEnvVars>,
            Map<String, Map<String, dynamic>>
          >(
            envVars,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultLatestDeploymentEnvVars,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environment': environment,
      'id': id,
      'isSkipped': isSkipped,
      'latestStage':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultLatestDeploymentLatestStage,
            Map<String, dynamic>
          >(latestStage, (value) => value.toMap()),
      'modifiedOn': modifiedOn,
      'projectId': projectId,
      'projectName': projectName,
      'shortId': shortId,
      'skipReason': skipReason,
      'source':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultLatestDeploymentSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'stages':
          pulumi.Input.mapInputValue<
            List<GetPagesProjectsResultLatestDeploymentStage>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<
                  GetPagesProjectsResultLatestDeploymentStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'url': url,
      'usesFunctions': usesFunctions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeInput(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      buildConfig: pulumi.decodeObjectInput(
        map['buildConfig'],
        GetPagesProjectsResultLatestDeploymentBuildConfig.fromMap,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      deploymentTrigger: pulumi.decodeObjectInput(
        map['deploymentTrigger'],
        GetPagesProjectsResultLatestDeploymentDeploymentTrigger.fromMap,
      ),
      envVars: pulumi.decodeInput(
        map['envVars'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectsResultLatestDeploymentEnvVars.fromMap,
        ),
      ),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isSkipped: pulumi.decodeInput(map['isSkipped'], pulumi.decodeBool),
      latestStage: pulumi.decodeObjectInput(
        map['latestStage'],
        GetPagesProjectsResultLatestDeploymentLatestStage.fromMap,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      shortId: pulumi.decodeInput(map['shortId'], pulumi.decodeString),
      skipReason: pulumi.decodeInput(map['skipReason'], pulumi.decodeString),
      source: pulumi.decodeObjectInput(
        map['source'],
        GetPagesProjectsResultLatestDeploymentSource.fromMap,
      ),
      stages: pulumi.decodeInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPagesProjectsResultLatestDeploymentStage.fromMap,
        ),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      usesFunctions: pulumi.decodeInput(
        map['usesFunctions'],
        pulumi.decodeBool,
      ),
    );
  }
}
