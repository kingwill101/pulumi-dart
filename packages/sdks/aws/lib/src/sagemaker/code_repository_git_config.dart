// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CodeRepositoryGitConfig({
  /// The default branch for the Git repository.
  final pulumi.Input<String?>? branch,

  /// The URL where the Git repository is located.
  required final pulumi.Input<String> repositoryUrl,

  /// ARN of the AWS Secrets Manager secret that contains the credentials used to access the git repository. The secret must have a staging label of AWSCURRENT and must be in the following format: `{"username": UserName, "password": Password}`
  final pulumi.Input<String?>? secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'repositoryUrl': repositoryUrl,
      'secretArn': ?secretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      repositoryUrl: pulumi.decodeInput(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
    );
  }
}
