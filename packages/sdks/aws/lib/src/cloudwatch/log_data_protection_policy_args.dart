// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudwatch_log_data_protection_policy_log_data_protection_policy_args_doc}
/// The set of arguments for LogDataProtectionPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_log_data_protection_policy_log_data_protection_policy_args_doc}
class const LogDataProtectionPolicyArgs({
  /// The name of the log group under which the log stream is to be created.
  required final pulumi.Input<String> logGroupName,

  /// Specifies the data protection policy in JSON. Read more at [Data protection policy syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/mask-sensitive-log-data-start.html#mask-sensitive-log-data-policysyntax).
  required final pulumi.Input<String> policyDocument,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupName': logGroupName,
      'policyDocument': policyDocument,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupName: pulumi.decodeInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      policyDocument: pulumi.decodeInput(
        map['policyDocument'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
