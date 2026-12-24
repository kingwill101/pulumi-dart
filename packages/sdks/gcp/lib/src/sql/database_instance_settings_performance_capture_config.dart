// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsPerformanceCaptureConfig({
  /// The minimum percentage of CPU utilization that triggers the performance capture. Valid range is 10 to 99. 0 disables the check.
  final pulumi.Input<int?>? cpuUtilizationThresholdPercent,

  /// Enable or disable the Performance Capture.
  final pulumi.Input<bool?>? enabled,

  /// The minimum number of undo log entries in the history list length that triggers the performance capture. Valid range is 10000 to 10000000. 0 disables the check.
  final pulumi.Input<int?>? historyListLengthThresholdCount,

  /// The minimum percentage of memory usage that triggers the performance capture. Valid range is 10 to 99. 0 disables the check.
  final pulumi.Input<int?>? memoryUsageThresholdPercent,

  /// The minimum number of consecutive readings above threshold that triggers instance state capture.
  final pulumi.Input<int?>? probeThreshold,

  /// The time interval in seconds between any two probes.
  final pulumi.Input<int?>? probingIntervalSeconds,

  /// The minimum number of server threads running to trigger the capture on primary.
  final pulumi.Input<int?>? runningThreadsThreshold,

  /// The minimum number of seconds replica must be lagging behind primary to trigger capture on replica.
  final pulumi.Input<int?>? secondsBehindSourceThreshold,

  /// The minimum number of semaphore waits that triggers the performance capture. Valid range is 10 to 10000. 0 disables the check.
  final pulumi.Input<int?>? semaphoreWaitThresholdCount,

  /// The amount of time in seconds that a transaction needs to have been open before getting recorded.
  final pulumi.Input<int?>? transactionDurationThreshold,

  /// A list of users to exclude from transaction termination. Entries can be in the format 'user@host' or just 'user'.
  final pulumi.Input<List<String>?>? transactionKillExcludedUserHosts,

  /// The amount of time in seconds that a transaction needs to have been open before the watcher starts terminating it. Valid range is 60 to 604800. 0 disables termination.
  final pulumi.Input<int?>? transactionKillThresholdSeconds,

  /// Determines which transactions are allowed to be terminated when they exceed transaction_kill_threshold_seconds. Possible values are: "TRANSACTION_KILL_TYPE_UNSPECIFIED", "READ_ONLY_TRANSACTIONS", "ALL_TRANSACTIONS".
  final pulumi.Input<String?>? transactionKillType,

  /// The minimum number of transactions in lock wait state that triggers the performance capture. Valid range is 10 to 10000. 0 disables the check.
  final pulumi.Input<int?>? transactionLockWaitThresholdCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuUtilizationThresholdPercent': ?cpuUtilizationThresholdPercent,
      'enabled': ?enabled,
      'historyListLengthThresholdCount': ?historyListLengthThresholdCount,
      'memoryUsageThresholdPercent': ?memoryUsageThresholdPercent,
      'probeThreshold': ?probeThreshold,
      'probingIntervalSeconds': ?probingIntervalSeconds,
      'runningThreadsThreshold': ?runningThreadsThreshold,
      'secondsBehindSourceThreshold': ?secondsBehindSourceThreshold,
      'semaphoreWaitThresholdCount': ?semaphoreWaitThresholdCount,
      'transactionDurationThreshold': ?transactionDurationThreshold,
      'transactionKillExcludedUserHosts': ?transactionKillExcludedUserHosts,
      'transactionKillThresholdSeconds': ?transactionKillThresholdSeconds,
      'transactionKillType': ?transactionKillType,
      'transactionLockWaitThresholdCount': ?transactionLockWaitThresholdCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuUtilizationThresholdPercent: pulumi.decodeOptionalInput(
        map['cpuUtilizationThresholdPercent'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      historyListLengthThresholdCount: pulumi.decodeOptionalInput(
        map['historyListLengthThresholdCount'],
        pulumi.decodeInt,
      ),
      memoryUsageThresholdPercent: pulumi.decodeOptionalInput(
        map['memoryUsageThresholdPercent'],
        pulumi.decodeInt,
      ),
      probeThreshold: pulumi.decodeOptionalInput(
        map['probeThreshold'],
        pulumi.decodeInt,
      ),
      probingIntervalSeconds: pulumi.decodeOptionalInput(
        map['probingIntervalSeconds'],
        pulumi.decodeInt,
      ),
      runningThreadsThreshold: pulumi.decodeOptionalInput(
        map['runningThreadsThreshold'],
        pulumi.decodeInt,
      ),
      secondsBehindSourceThreshold: pulumi.decodeOptionalInput(
        map['secondsBehindSourceThreshold'],
        pulumi.decodeInt,
      ),
      semaphoreWaitThresholdCount: pulumi.decodeOptionalInput(
        map['semaphoreWaitThresholdCount'],
        pulumi.decodeInt,
      ),
      transactionDurationThreshold: pulumi.decodeOptionalInput(
        map['transactionDurationThreshold'],
        pulumi.decodeInt,
      ),
      transactionKillExcludedUserHosts: pulumi.decodeOptionalInput(
        map['transactionKillExcludedUserHosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transactionKillThresholdSeconds: pulumi.decodeOptionalInput(
        map['transactionKillThresholdSeconds'],
        pulumi.decodeInt,
      ),
      transactionKillType: pulumi.decodeOptionalInput(
        map['transactionKillType'],
        pulumi.decodeString,
      ),
      transactionLockWaitThresholdCount: pulumi.decodeOptionalInput(
        map['transactionLockWaitThresholdCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
