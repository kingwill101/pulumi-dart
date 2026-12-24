// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobSourceControlDetails({
  /// Type of authentication, which can be an authentication token stored in Amazon Web Services Secrets Manager, or a personal access token. Valid values are: `PERSONAL_ACCESS_TOKEN` and `AWS_SECRETS_MANAGER`.
  final pulumi.Input<String?>? authStrategy,

  /// Value of an authorization token.
  final pulumi.Input<String?>? authToken,

  /// Branch in the remote repository.
  final pulumi.Input<String?>? branch,

  /// Folder in the remote repository.
  final pulumi.Input<String?>? folder,

  /// Last commit ID for a commit in the remote repository.
  final pulumi.Input<String?>? lastCommitId,

  /// Owner of the remote repository that contains the job artifacts.
  final pulumi.Input<String?>? owner,

  /// Provider for the remote repository. Valid values are: `GITHUB`, `GITLAB`, `BITBUCKET`, and `AWS_CODE_COMMIT`.
  final pulumi.Input<String?>? provider,

  /// Name of the remote repository that contains the job artifacts.
  final pulumi.Input<String?>? repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authStrategy': ?authStrategy,
      'authToken': ?authToken,
      'branch': ?branch,
      'folder': ?folder,
      'lastCommitId': ?lastCommitId,
      'owner': ?owner,
      'provider': ?provider,
      'repository': ?repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authStrategy: pulumi.decodeOptionalInput(
        map['authStrategy'],
        pulumi.decodeString,
      ),
      authToken: pulumi.decodeOptionalInput(
        map['authToken'],
        pulumi.decodeString,
      ),
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      lastCommitId: pulumi.decodeOptionalInput(
        map['lastCommitId'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      provider: pulumi.decodeOptionalInput(
        map['provider'],
        pulumi.decodeString,
      ),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
    );
  }
}
