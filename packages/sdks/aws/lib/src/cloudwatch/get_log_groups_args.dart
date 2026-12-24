// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudwatch_get_log_groups_get_log_groups_args_doc}
/// Arguments for getLogGroups.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_get_log_groups_get_log_groups_args_doc}
class const GetLogGroupsArgs({
  /// Group prefix of the CloudWatch log groups to list
  final pulumi.Input<String?>? logGroupNamePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupNamePrefix': ?logGroupNamePrefix,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupNamePrefix: pulumi.decodeOptionalInput(
        map['logGroupNamePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
