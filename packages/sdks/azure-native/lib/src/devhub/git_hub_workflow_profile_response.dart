// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acrresponse.dart';
import 'deployment_properties_response.dart';
import 'git_hub_workflow_profile_response_oidc_credentials.dart';
import 'workflow_run_response.dart';

/// GitHub Workflow Profile
class const GitHubWorkflowProfileResponse({
  /// Information on the azure container registry
  final pulumi.Input<ACRResponse?>? acr,

  /// The Azure Kubernetes Cluster Resource the application will be deployed to.
  final pulumi.Input<String?>? aksResourceId,

  /// Determines the authorization status of requests.
  required final pulumi.Input<String> authStatus,

  /// Repository Branch Name
  final pulumi.Input<String?>? branchName,
  final pulumi.Input<DeploymentPropertiesResponse?>? deploymentProperties,

  /// Path to Dockerfile Build Context within the repository.
  final pulumi.Input<String?>? dockerBuildContext,

  /// Path to the Dockerfile within the repository.
  final pulumi.Input<String?>? dockerfile,
  final pulumi.Input<WorkflowRunResponse?>? lastWorkflowRun,

  /// Kubernetes namespace the application is deployed to.
  final pulumi.Input<String?>? namespace,

  /// The fields needed for OIDC with GitHub.
  final pulumi.Input<GitHubWorkflowProfileResponseOidcCredentials?>?
  oidcCredentials,

  /// The status of the Pull Request submitted against the users repository.
  required final pulumi.Input<String> prStatus,

  /// The URL to the Pull Request submitted against the users repository.
  required final pulumi.Input<String> prURL,

  /// The number associated with the submitted pull request.
  required final pulumi.Input<int> pullNumber,

  /// Repository Name
  final pulumi.Input<String?>? repositoryName,

  /// Repository Owner
  final pulumi.Input<String?>? repositoryOwner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acr':
          ?pulumi.Input.mapOptionalInputValue<
            ACRResponse,
            Map<String, dynamic>
          >(acr, (value) => value.toMap()),
      'aksResourceId': ?aksResourceId,
      'authStatus': authStatus,
      'branchName': ?branchName,
      'deploymentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentPropertiesResponse,
            Map<String, dynamic>
          >(deploymentProperties, (value) => value.toMap()),
      'dockerBuildContext': ?dockerBuildContext,
      'dockerfile': ?dockerfile,
      'lastWorkflowRun':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowRunResponse,
            Map<String, dynamic>
          >(lastWorkflowRun, (value) => value.toMap()),
      'namespace': ?namespace,
      'oidcCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            GitHubWorkflowProfileResponseOidcCredentials,
            Map<String, dynamic>
          >(oidcCredentials, (value) => value.toMap()),
      'prStatus': prStatus,
      'prURL': prURL,
      'pullNumber': pullNumber,
      'repositoryName': ?repositoryName,
      'repositoryOwner': ?repositoryOwner,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acr: pulumi.decodeOptionalObjectInput(map['acr'], ACRResponse.fromMap),
      aksResourceId: pulumi.decodeOptionalInput(
        map['aksResourceId'],
        pulumi.decodeString,
      ),
      authStatus: pulumi.decodeInput(map['authStatus'], pulumi.decodeString),
      branchName: pulumi.decodeOptionalInput(
        map['branchName'],
        pulumi.decodeString,
      ),
      deploymentProperties: pulumi.decodeOptionalObjectInput(
        map['deploymentProperties'],
        DeploymentPropertiesResponse.fromMap,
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
        WorkflowRunResponse.fromMap,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      oidcCredentials: pulumi.decodeOptionalObjectInput(
        map['oidcCredentials'],
        GitHubWorkflowProfileResponseOidcCredentials.fromMap,
      ),
      prStatus: pulumi.decodeInput(map['prStatus'], pulumi.decodeString),
      prURL: pulumi.decodeInput(map['prURL'], pulumi.decodeString),
      pullNumber: pulumi.decodeInput(map['pullNumber'], pulumi.decodeInt),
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
