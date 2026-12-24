// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ecr_pull_time_update_exclusion_pull_time_update_exclusion_args_doc}
/// The set of arguments for PullTimeUpdateExclusion.
/// {@endtemplate}
/// {@macro pulumi_ecr_pull_time_update_exclusion_pull_time_update_exclusion_args_doc}
class const PullTimeUpdateExclusionArgs({
  /// ARN of the IAM principal to exclude from having image pull times recorded.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> principalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'principalArn': principalArn, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalArn: pulumi.decodeInput(
        map['principalArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
