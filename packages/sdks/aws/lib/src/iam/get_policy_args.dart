// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_policy_get_policy_args_doc}
/// Arguments for getPolicy.
/// {@endtemplate}
/// {@macro pulumi_iam_get_policy_get_policy_args_doc}
class const GetPolicyArgs({
  /// ARN of the IAM policy.
  /// Conflicts with `name` and `pathPrefix`.
  final pulumi.Input<String?>? arn,

  /// Name of the IAM policy.
  /// Conflicts with `arn`.
  final pulumi.Input<String?>? name,

  /// Prefix of the path to the IAM policy.
  /// Defaults to a slash (`/`).
  /// Conflicts with `arn`.
  final pulumi.Input<String?>? pathPrefix,

  /// Key-value mapping of tags for the IAM Policy.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'pathPrefix': ?pathPrefix,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pathPrefix: pulumi.decodeOptionalInput(
        map['pathPrefix'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
