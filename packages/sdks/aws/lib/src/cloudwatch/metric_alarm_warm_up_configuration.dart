// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetricAlarmWarmUpConfiguration({
  /// Whether to wait for the full warm-up period before evaluation begins, even if metric data arrives earlier. When `false`, the warm-up period ends early as soon as the alarm has enough data to fill its evaluation window. Defaults to `false`.
  ///
  /// &gt; **Note:** The warm-up period applies once, when the alarm is created. Changing the warm-up configuration after the warm-up period ends does not start a new warm-up period. See [Alarm warm-up periods](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-warm-up.html) in the Amazon CloudWatch User Guide.
  final pulumi.Input<bool?>? onlyStartEvaluatingAfterWarmUpPeriodEnds,

  /// Length of the warm-up period, in minutes. Valid values are `1` to `2880`.
  required final pulumi.Input<int> warmUpPeriodDurationInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onlyStartEvaluatingAfterWarmUpPeriodEnds':
          ?onlyStartEvaluatingAfterWarmUpPeriodEnds,
      'warmUpPeriodDurationInMinutes': warmUpPeriodDurationInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onlyStartEvaluatingAfterWarmUpPeriodEnds: pulumi.decodeOptionalInput(
        map['onlyStartEvaluatingAfterWarmUpPeriodEnds'],
        pulumi.decodeBool,
      ),
      warmUpPeriodDurationInMinutes: pulumi.decodeInput(
        map['warmUpPeriodDurationInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
