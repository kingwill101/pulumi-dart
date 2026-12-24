// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_info_response.dart';
import 'pull_request_response.dart';
import 'repository_resource_info_response.dart';
import 'repository_response.dart';
import 'service_principal_response.dart';
import 'system_data_response.dart';
import 'workload_identity_federation_response.dart';

/// Result data returned by getSourceControl.
class const GetSourceControlResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Array of source control content types.
  final List<String>? contentTypes,

  /// A description of the source control
  final String? description,

  /// The display name of the source control
  final String? displayName,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Information regarding the latest deployment for the source control.
  final DeploymentInfoResponse? lastDeploymentInfo,

  /// The name of the resource
  final String? name,

  /// Information regarding the pull request of the source control.
  final PullRequestResponse? pullRequest,

  /// The repository type of the source control
  final String? repoType,

  /// Repository metadata.
  final RepositoryResponse? repository,

  /// Information regarding the resources created in user's repository.
  final RepositoryResourceInfoResponse? repositoryResourceInfo,

  /// Service principal metadata.
  final ServicePrincipalResponse? servicePrincipal,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The version number associated with the source control
  final String? version,

  /// Workload Identity metadata.
  final WorkloadIdentityFederationResponse? workloadIdentityFederation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'contentTypes': ?contentTypes,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'id': ?id,
      'lastDeploymentInfo': ?lastDeploymentInfo?.toMap(),
      'name': ?name,
      'pullRequest': ?pullRequest?.toMap(),
      'repoType': ?repoType,
      'repository': ?repository?.toMap(),
      'repositoryResourceInfo': ?repositoryResourceInfo?.toMap(),
      'servicePrincipal': ?servicePrincipal?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'version': ?version,
      'workloadIdentityFederation': ?workloadIdentityFederation?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contentTypes: pulumi.decodeOptional(
        map['contentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastDeploymentInfo: pulumi.decodeNullableObject(
        map['lastDeploymentInfo'],
        DeploymentInfoResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pullRequest: pulumi.decodeNullableObject(
        map['pullRequest'],
        PullRequestResponse.fromMap,
      ),
      repoType: pulumi.decodeOptional(map['repoType'], pulumi.decodeString),
      repository: pulumi.decodeNullableObject(
        map['repository'],
        RepositoryResponse.fromMap,
      ),
      repositoryResourceInfo: pulumi.decodeNullableObject(
        map['repositoryResourceInfo'],
        RepositoryResourceInfoResponse.fromMap,
      ),
      servicePrincipal: pulumi.decodeNullableObject(
        map['servicePrincipal'],
        ServicePrincipalResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      workloadIdentityFederation: pulumi.decodeNullableObject(
        map['workloadIdentityFederation'],
        WorkloadIdentityFederationResponse.fromMap,
      ),
    );
  }
}
