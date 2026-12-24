// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository.dart';
import 'repository_access.dart';
import 'repository_resource_info.dart';
import 'service_principal.dart';

/// {@template pulumi_securityinsights_source_control_args_doc}
/// The set of arguments for SourceControl.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_source_control_args_doc}
class const SourceControlArgs({
  /// Array of source control content types.
  required final pulumi.Input<List<dynamic>> contentTypes,

  /// A description of the source control
  final pulumi.Input<String?>? description,

  /// The display name of the source control
  required final pulumi.Input<String> displayName,

  /// The repository type of the source control
  required final pulumi.Input<dynamic> repoType,

  /// Repository metadata.
  required final pulumi.Input<Repository> repository,

  /// Repository access credentials. This is write-only object and it never returns back to a user.
  final pulumi.Input<RepositoryAccess?>? repositoryAccess,

  /// Information regarding the resources created in user's repository.
  final pulumi.Input<RepositoryResourceInfo?>? repositoryResourceInfo,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Service principal metadata.
  final pulumi.Input<ServicePrincipal?>? servicePrincipal,

  /// Source control Id
  final pulumi.Input<String?>? sourceControlId,

  /// The name of the monitor workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentTypes': contentTypes,
      'description': ?description,
      'displayName': displayName,
      'repoType': repoType,
      'repository':
          pulumi.Input.mapInputValue<Repository, Map<String, dynamic>>(
            repository,
            (value) => value.toMap(),
          ),
      'repositoryAccess':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryAccess,
            Map<String, dynamic>
          >(repositoryAccess, (value) => value.toMap()),
      'repositoryResourceInfo':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryResourceInfo,
            Map<String, dynamic>
          >(repositoryResourceInfo, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'servicePrincipal':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePrincipal,
            Map<String, dynamic>
          >(servicePrincipal, (value) => value.toMap()),
      'sourceControlId': ?sourceControlId,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentTypes: pulumi.decodeInput(
        map['contentTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      repoType: pulumi.decodeInput(map['repoType'], (value) => value),
      repository: pulumi.decodeObjectInput(
        map['repository'],
        Repository.fromMap,
      ),
      repositoryAccess: pulumi.decodeOptionalObjectInput(
        map['repositoryAccess'],
        RepositoryAccess.fromMap,
      ),
      repositoryResourceInfo: pulumi.decodeOptionalObjectInput(
        map['repositoryResourceInfo'],
        RepositoryResourceInfo.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      servicePrincipal: pulumi.decodeOptionalObjectInput(
        map['servicePrincipal'],
        ServicePrincipal.fromMap,
      ),
      sourceControlId: pulumi.decodeOptionalInput(
        map['sourceControlId'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
