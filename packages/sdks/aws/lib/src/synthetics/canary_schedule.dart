// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'canary_schedule_retry_config.dart';

class const CanarySchedule({
  /// Duration in seconds, for the canary to continue making regular runs according to the schedule in the Expression value.
  final pulumi.Input<int?>? durationInSeconds,

  /// Rate expression or cron expression that defines how often the canary is to run. For rate expression, the syntax is `rate(number unit)`. _unit_ can be `minute`, `minutes`, or `hour`. For cron expression, the syntax is `cron(expression)`. For more information about the syntax for cron expressions, see [Scheduling canary runs using cron](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_cron.html).
  required final pulumi.Input<String> expression,

  /// Configuration block for canary retries. Detailed below.
  final pulumi.Input<CanaryScheduleRetryConfig?>? retryConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'durationInSeconds': ?durationInSeconds,
      'expression': expression,
      'retryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CanaryScheduleRetryConfig,
            Map<String, dynamic>
          >(retryConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationInSeconds: pulumi.decodeOptionalInput(
        map['durationInSeconds'],
        pulumi.decodeInt,
      ),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      retryConfig: pulumi.decodeOptionalObjectInput(
        map['retryConfig'],
        CanaryScheduleRetryConfig.fromMap,
      ),
    );
  }
}
