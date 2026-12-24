// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Git integration settings
class const WorkspaceRepositoryConfigurationResponse({
  /// Account name
  final pulumi.Input<String?>? accountName,

  /// Collaboration branch
  final pulumi.Input<String?>? collaborationBranch,

  /// GitHub Enterprise host name. For example: `https://github.mydomain.com`
  final pulumi.Input<String?>? hostName,

  /// The last commit ID
  final pulumi.Input<String?>? lastCommitId,

  /// VSTS project name
  final pulumi.Input<String?>? projectName,

  /// Repository name
  final pulumi.Input<String?>? repositoryName,

  /// Root folder to use in the repository
  final pulumi.Input<String?>? rootFolder,

  /// The VSTS tenant ID
  final pulumi.Input<String?>? tenantId,

  /// Type of workspace repositoryID configuration. Example WorkspaceVSTSConfiguration, WorkspaceGitHubConfiguration
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'collaborationBranch': ?collaborationBranch,
      'hostName': ?hostName,
      'lastCommitId': ?lastCommitId,
      'projectName': ?projectName,
      'repositoryName': ?repositoryName,
      'rootFolder': ?rootFolder,
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      collaborationBranch: pulumi.decodeOptionalInput(
        map['collaborationBranch'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      lastCommitId: pulumi.decodeOptionalInput(
        map['lastCommitId'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeOptionalInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      rootFolder: pulumi.decodeOptionalInput(
        map['rootFolder'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
