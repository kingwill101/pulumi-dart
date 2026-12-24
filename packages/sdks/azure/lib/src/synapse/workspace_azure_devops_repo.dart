// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceAzureDevopsRepo({
  /// Specifies the Azure DevOps account name.
  required final pulumi.Input<String> accountName,

  /// Specifies the collaboration branch of the repository to get code from.
  required final pulumi.Input<String> branchName,

  /// The last commit ID.
  final pulumi.Input<String?>? lastCommitId,

  /// Specifies the name of the Azure DevOps project.
  required final pulumi.Input<String> projectName,

  /// Specifies the name of the git repository.
  required final pulumi.Input<String> repositoryName,

  /// Specifies the root folder within the repository. Set to `/` for the top level.
  required final pulumi.Input<String> rootFolder,

  /// the ID of the tenant for the Azure DevOps account.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'branchName': branchName,
      'lastCommitId': ?lastCommitId,
      'projectName': projectName,
      'repositoryName': repositoryName,
      'rootFolder': rootFolder,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      branchName: pulumi.decodeInput(map['branchName'], pulumi.decodeString),
      lastCommitId: pulumi.decodeOptionalInput(
        map['lastCommitId'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      rootFolder: pulumi.decodeInput(map['rootFolder'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
