import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_document.dart';

/// Input properties used for looking up and filtering RepositoryPolicy resources.
class const RepositoryPolicyState({
  /// The policy document. This is a JSON formatted string.
  final pulumi.Input<dynamic>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The registry ID where the repository was created.
  final pulumi.Input<String?>? registryId,

  /// Name of the repository to apply the policy.
  final pulumi.Input<String?>? repository,
}) {
  /// Typed view of [policy].
  pulumi.Output<pulumi.Union<String, PolicyDocument>?>? get policyValue =>
      policy?.toOutput().apply<pulumi.Union<String, PolicyDocument>?>(
        (value) => switch (value) {
          null => null,
          String item => pulumi.Union<String, PolicyDocument>.fromT0(item),
          PolicyDocument item => pulumi.Union<String, PolicyDocument>.fromT1(
            item,
          ),
          Map item => pulumi.Union<String, PolicyDocument>.fromT1(
            pulumi.decodeObject(item, PolicyDocument.fromMap),
          ),
          _ => throw FormatException('Invalid value for policy'),
        },
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': ?policy,
      'region': ?region,
      'registryId': ?registryId,
      'repository': ?repository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], (value) => value),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
    );
  }
}
