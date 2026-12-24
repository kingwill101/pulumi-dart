// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFactoryGithubConfiguration({
  /// The VSTS account name.
  required final pulumi.Input<String> accountName,

  /// The branch of the repository to get code from.
  required final pulumi.Input<String> branchName,

  /// The GitHub repository url.
  required final pulumi.Input<String> gitUrl,

  /// The name of the git repository.
  required final pulumi.Input<String> repositoryName,

  /// The root folder within the repository.
  required final pulumi.Input<String> rootFolder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'branchName': branchName,
      'gitUrl': gitUrl,
      'repositoryName': repositoryName,
      'rootFolder': rootFolder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      branchName: pulumi.decodeInput(map['branchName'], pulumi.decodeString),
      gitUrl: pulumi.decodeInput(map['gitUrl'], pulumi.decodeString),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      rootFolder: pulumi.decodeInput(map['rootFolder'], pulumi.decodeString),
    );
  }
}
