// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directoryservice_log_subscription_log_subscription_args_doc}
/// The set of arguments for LogSubscription.
/// {@endtemplate}
/// {@macro pulumi_directoryservice_log_subscription_log_subscription_args_doc}
class const LogSubscriptionArgs({
  /// ID of directory.
  required final pulumi.Input<String> directoryId,

  /// Name of the CloudWatch log group to which the logs should be published. The log group should be already created and the directory service principal should be provided with required permission to create stream and publish logs. Changing this value would delete the current subscription and create a new one. A directory can only have one log subscription at a time.
  required final pulumi.Input<String> logGroupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryId': directoryId,
      'logGroupName': logGroupName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      logGroupName: pulumi.decodeInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
