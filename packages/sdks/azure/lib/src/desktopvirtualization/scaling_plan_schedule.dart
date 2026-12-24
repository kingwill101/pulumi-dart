// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScalingPlanSchedule({
  /// A list of Days of the Week on which this schedule will be used. Possible values are `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, and `Sunday`
  required final pulumi.Input<List<String>> daysOfWeeks,

  /// The name of the schedule.
  required final pulumi.Input<String> name,

  /// The load Balancing Algorithm to use during Off-Peak Hours. Possible values are `DepthFirst` and `BreadthFirst`.
  required final pulumi.Input<String> offPeakLoadBalancingAlgorithm,

  /// The time at which Off-Peak scaling will begin. This is also the end-time for the Ramp-Down period. The time must be specified in "HH:MM" format.
  required final pulumi.Input<String> offPeakStartTime,

  /// The load Balancing Algorithm to use during Peak Hours. Possible values are `DepthFirst` and `BreadthFirst`.
  required final pulumi.Input<String> peakLoadBalancingAlgorithm,

  /// The time at which Peak scaling will begin. This is also the end-time for the Ramp-Up period. The time must be specified in "HH:MM" format.
  required final pulumi.Input<String> peakStartTime,

  /// This is the value in percentage of used host pool capacity that will be considered to evaluate whether to turn on/off virtual machines during the ramp-down and off-peak hours. For example, if capacity threshold is specified as 60% and your total host pool capacity is 100 sessions, autoscale will turn on additional session hosts once the host pool exceeds a load of 60 sessions.
  required final pulumi.Input<int> rampDownCapacityThresholdPercent,

  /// Whether users will be forced to log-off session hosts once the `rampDownWaitTimeMinutes` value has been exceeded during the Ramp-Down period. Possible values are `true` and `false`.
  required final pulumi.Input<bool> rampDownForceLogoffUsers,

  /// The load Balancing Algorithm to use during the Ramp-Down period. Possible values are `DepthFirst` and `BreadthFirst`.
  required final pulumi.Input<String> rampDownLoadBalancingAlgorithm,

  /// The minimum percentage of session host virtual machines that you would like to get to for ramp-down and off-peak hours. For example, if Minimum percentage of hosts is specified as 10% and total number of session hosts in your host pool is 10, autoscale will ensure a minimum of 1 session host is available to take user connections.
  required final pulumi.Input<int> rampDownMinimumHostsPercent,

  /// The notification message to send to users during Ramp-Down period when they are required to log-off.
  required final pulumi.Input<String> rampDownNotificationMessage,

  /// The time at which Ramp-Down scaling will begin. This is also the end-time for the Ramp-Up period. The time must be specified in "HH:MM" format.
  required final pulumi.Input<String> rampDownStartTime,

  /// Controls Session Host shutdown behaviour during Ramp-Down period. Session Hosts can either be shutdown when all sessions on the Session Host have ended, or when there are no Active sessions left on the Session Host. Possible values are `ZeroSessions` and `ZeroActiveSessions`.
  required final pulumi.Input<String> rampDownStopHostsWhen,

  /// The number of minutes during Ramp-Down period that autoscale will wait after setting the session host VMs to drain mode, notifying any currently signed in users to save their work before forcing the users to logoff. Once all user sessions on the session host VM have been logged off, Autoscale will shut down the VM.
  required final pulumi.Input<int> rampDownWaitTimeMinutes,

  /// This is the value of percentage of used host pool capacity that will be considered to evaluate whether to turn on/off virtual machines during the ramp-up and peak hours. For example, if capacity threshold is specified as `60%` and your total host pool capacity is `100` sessions, autoscale will turn on additional session hosts once the host pool exceeds a load of `60` sessions.
  final pulumi.Input<int?>? rampUpCapacityThresholdPercent,

  /// The load Balancing Algorithm to use during the Ramp-Up period. Possible values are `DepthFirst` and `BreadthFirst`.
  required final pulumi.Input<String> rampUpLoadBalancingAlgorithm,

  /// Specifies the minimum percentage of session host virtual machines to start during ramp-up for peak hours. For example, if Minimum percentage of hosts is specified as `10%` and total number of session hosts in your host pool is `10`, autoscale will ensure a minimum of `1` session host is available to take user connections.
  final pulumi.Input<int?>? rampUpMinimumHostsPercent,

  /// The time at which Ramp-Up scaling will begin. This is also the end-time for the Ramp-Up period. The time must be specified in "HH:MM" format.
  required final pulumi.Input<String> rampUpStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeeks': daysOfWeeks,
      'name': name,
      'offPeakLoadBalancingAlgorithm': offPeakLoadBalancingAlgorithm,
      'offPeakStartTime': offPeakStartTime,
      'peakLoadBalancingAlgorithm': peakLoadBalancingAlgorithm,
      'peakStartTime': peakStartTime,
      'rampDownCapacityThresholdPercent': rampDownCapacityThresholdPercent,
      'rampDownForceLogoffUsers': rampDownForceLogoffUsers,
      'rampDownLoadBalancingAlgorithm': rampDownLoadBalancingAlgorithm,
      'rampDownMinimumHostsPercent': rampDownMinimumHostsPercent,
      'rampDownNotificationMessage': rampDownNotificationMessage,
      'rampDownStartTime': rampDownStartTime,
      'rampDownStopHostsWhen': rampDownStopHostsWhen,
      'rampDownWaitTimeMinutes': rampDownWaitTimeMinutes,
      'rampUpCapacityThresholdPercent': ?rampUpCapacityThresholdPercent,
      'rampUpLoadBalancingAlgorithm': rampUpLoadBalancingAlgorithm,
      'rampUpMinimumHostsPercent': ?rampUpMinimumHostsPercent,
      'rampUpStartTime': rampUpStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeeks: pulumi.decodeInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      offPeakLoadBalancingAlgorithm: pulumi.decodeInput(
        map['offPeakLoadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      offPeakStartTime: pulumi.decodeInput(
        map['offPeakStartTime'],
        pulumi.decodeString,
      ),
      peakLoadBalancingAlgorithm: pulumi.decodeInput(
        map['peakLoadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      peakStartTime: pulumi.decodeInput(
        map['peakStartTime'],
        pulumi.decodeString,
      ),
      rampDownCapacityThresholdPercent: pulumi.decodeInput(
        map['rampDownCapacityThresholdPercent'],
        pulumi.decodeInt,
      ),
      rampDownForceLogoffUsers: pulumi.decodeInput(
        map['rampDownForceLogoffUsers'],
        pulumi.decodeBool,
      ),
      rampDownLoadBalancingAlgorithm: pulumi.decodeInput(
        map['rampDownLoadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      rampDownMinimumHostsPercent: pulumi.decodeInput(
        map['rampDownMinimumHostsPercent'],
        pulumi.decodeInt,
      ),
      rampDownNotificationMessage: pulumi.decodeInput(
        map['rampDownNotificationMessage'],
        pulumi.decodeString,
      ),
      rampDownStartTime: pulumi.decodeInput(
        map['rampDownStartTime'],
        pulumi.decodeString,
      ),
      rampDownStopHostsWhen: pulumi.decodeInput(
        map['rampDownStopHostsWhen'],
        pulumi.decodeString,
      ),
      rampDownWaitTimeMinutes: pulumi.decodeInput(
        map['rampDownWaitTimeMinutes'],
        pulumi.decodeInt,
      ),
      rampUpCapacityThresholdPercent: pulumi.decodeOptionalInput(
        map['rampUpCapacityThresholdPercent'],
        pulumi.decodeInt,
      ),
      rampUpLoadBalancingAlgorithm: pulumi.decodeInput(
        map['rampUpLoadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      rampUpMinimumHostsPercent: pulumi.decodeOptionalInput(
        map['rampUpMinimumHostsPercent'],
        pulumi.decodeInt,
      ),
      rampUpStartTime: pulumi.decodeInput(
        map['rampUpStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
