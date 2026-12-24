// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FactoryGithubConfiguration({
  /// Specifies the GitHub account name.
  required final pulumi.Input<String> accountName,

  /// Specifies the branch of the repository to get code from.
  required final pulumi.Input<String> branchName,

  /// Specifies the GitHub Enterprise host name. For example: &lt;https://github.mydomain.com&gt;. Use &lt;https://github.com&gt; for open source repositories.
  final pulumi.Input<String?>? gitUrl,

  /// Is automated publishing enabled? Defaults to `true`.
  ///
  /// &gt; **Note:** You must log in to the Data Factory management UI to complete the authentication to the GitHub repository.
  final pulumi.Input<bool?>? publishingEnabled,

  /// Specifies the name of the git repository.
  required final pulumi.Input<String> repositoryName,

  /// Specifies the root folder within the repository. Set to `/` for the top level.
  required final pulumi.Input<String> rootFolder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'branchName': branchName,
      'gitUrl': ?gitUrl,
      'publishingEnabled': ?publishingEnabled,
      'repositoryName': repositoryName,
      'rootFolder': rootFolder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      branchName: pulumi.decodeInput(map['branchName'], pulumi.decodeString),
      gitUrl: pulumi.decodeOptionalInput(map['gitUrl'], pulumi.decodeString),
      publishingEnabled: pulumi.decodeOptionalInput(
        map['publishingEnabled'],
        pulumi.decodeBool,
      ),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      rootFolder: pulumi.decodeInput(map['rootFolder'], pulumi.decodeString),
    );
  }
}
