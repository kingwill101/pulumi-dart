// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFactoryVstsConfiguration({
  /// The VSTS account name.
  required final pulumi.Input<String> accountName,

  /// The branch of the repository to get code from.
  required final pulumi.Input<String> branchName,

  /// The name of the VSTS project.
  required final pulumi.Input<String> projectName,

  /// The name of the git repository.
  required final pulumi.Input<String> repositoryName,

  /// The root folder within the repository.
  required final pulumi.Input<String> rootFolder,

  /// The Tenant ID associated with the VSTS account.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'branchName': branchName,
      'projectName': projectName,
      'repositoryName': repositoryName,
      'rootFolder': rootFolder,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      branchName: pulumi.decodeInput(map['branchName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      rootFolder: pulumi.decodeInput(map['rootFolder'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
