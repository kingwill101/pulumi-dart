// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acr.dart';
import 'deployment_properties.dart';
import 'git_hub_workflow_profile_oidc_credentials.dart';
import 'workflow_run.dart';

/// GitHub Workflow Profile
class const GitHubWorkflowProfile({
  /// Information on the azure container registry
  final pulumi.Input<ACR?>? acr,

  /// The Azure Kubernetes Cluster Resource the application will be deployed to.
  final pulumi.Input<String?>? aksResourceId,

  /// Repository Branch Name
  final pulumi.Input<String?>? branchName,
  final pulumi.Input<DeploymentProperties?>? deploymentProperties,

  /// Path to Dockerfile Build Context within the repository.
  final pulumi.Input<String?>? dockerBuildContext,

  /// Path to the Dockerfile within the repository.
  final pulumi.Input<String?>? dockerfile,
  final pulumi.Input<WorkflowRun?>? lastWorkflowRun,

  /// Kubernetes namespace the application is deployed to.
  final pulumi.Input<String?>? namespace,

  /// The fields needed for OIDC with GitHub.
  final pulumi.Input<GitHubWorkflowProfileOidcCredentials?>? oidcCredentials,

  /// Repository Name
  final pulumi.Input<String?>? repositoryName,

  /// Repository Owner
  final pulumi.Input<String?>? repositoryOwner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acr': ?pulumi.Input.mapOptionalInputValue<ACR, Map<String, dynamic>>(
        acr,
        (value) => value.toMap(),
      ),
      'aksResourceId': ?aksResourceId,
      'branchName': ?branchName,
      'deploymentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentProperties,
            Map<String, dynamic>
          >(deploymentProperties, (value) => value.toMap()),
      'dockerBuildContext': ?dockerBuildContext,
      'dockerfile': ?dockerfile,
      'lastWorkflowRun':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowRun,
            Map<String, dynamic>
          >(lastWorkflowRun, (value) => value.toMap()),
      'namespace': ?namespace,
      'oidcCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            GitHubWorkflowProfileOidcCredentials,
            Map<String, dynamic>
          >(oidcCredentials, (value) => value.toMap()),
      'repositoryName': ?repositoryName,
      'repositoryOwner': ?repositoryOwner,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acr: pulumi.decodeOptionalObjectInput(map['acr'], ACR.fromMap),
      aksResourceId: pulumi.decodeOptionalInput(
        map['aksResourceId'],
        pulumi.decodeString,
      ),
      branchName: pulumi.decodeOptionalInput(
        map['branchName'],
        pulumi.decodeString,
      ),
      deploymentProperties: pulumi.decodeOptionalObjectInput(
        map['deploymentProperties'],
        DeploymentProperties.fromMap,
      ),
      dockerBuildContext: pulumi.decodeOptionalInput(
        map['dockerBuildContext'],
        pulumi.decodeString,
      ),
      dockerfile: pulumi.decodeOptionalInput(
        map['dockerfile'],
        pulumi.decodeString,
      ),
      lastWorkflowRun: pulumi.decodeOptionalObjectInput(
        map['lastWorkflowRun'],
        WorkflowRun.fromMap,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      oidcCredentials: pulumi.decodeOptionalObjectInput(
        map['oidcCredentials'],
        GitHubWorkflowProfileOidcCredentials.fromMap,
      ),
      repositoryName: pulumi.decodeOptionalInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      repositoryOwner: pulumi.decodeOptionalInput(
        map['repositoryOwner'],
        pulumi.decodeString,
      ),
    );
  }
}
