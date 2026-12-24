// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Alias resources.
class const AliasState({
  /// ARN of the key alias.
  final pulumi.Input<String?>? arn,

  /// Display name of the alias. The name must start with the word "alias" followed by a forward slash (alias/).
  final pulumi.Input<String?>? name,

  /// Creates a unique alias beginning with the specified prefix. The name must start with the word "alias" followed by a forward slash (alias/). Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the target key identifier.
  final pulumi.Input<String?>? targetKeyArn,

  /// Identifier for the key for which the alias is for, can be either an ARN or key_id.
  final pulumi.Input<String?>? targetKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      'targetKeyArn': ?targetKeyArn,
      'targetKeyId': ?targetKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetKeyArn: pulumi.decodeOptionalInput(
        map['targetKeyArn'],
        pulumi.decodeString,
      ),
      targetKeyId: pulumi.decodeOptionalInput(
        map['targetKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
