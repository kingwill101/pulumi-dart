// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RepositoryPolicy resources.
class const RepositoryPolicyState({
  /// The policy document. This is a JSON formatted string.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The registry ID where the repository was created.
  final pulumi.Input<String?>? registryId,

  /// Name of the repository to apply the policy.
  final pulumi.Input<String?>? repositoryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': ?policy,
      'region': ?region,
      'registryId': ?registryId,
      'repositoryName': ?repositoryName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
      repositoryName: pulumi.decodeOptionalInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
    );
  }
}
