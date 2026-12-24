// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiCustomJobJobSpecScheduling({
  /// Indicates if the job should retry for internal errors after the job starts running.
  final pulumi.Input<bool?>? disableRetries,

  /// The maximum duration that a job will wait for the requested resources to be provisioned if the scheduling strategy is set to FLEX_START.
  final pulumi.Input<String?>? maxWaitDuration,

  /// Restarts the entire CustomJob if a worker gets restarted.
  final pulumi.Input<bool?>? restartJobOnWorkerRestart,

  /// This determines which type of scheduling strategy to use. Possible values: ["STANDARD", "SPOT", "FLEX_START"]
  final pulumi.Input<String?>? strategy,

  /// The maximum job running time. The default is 7 days. A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableRetries': ?disableRetries,
      'maxWaitDuration': ?maxWaitDuration,
      'restartJobOnWorkerRestart': ?restartJobOnWorkerRestart,
      'strategy': ?strategy,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableRetries: pulumi.decodeOptionalInput(
        map['disableRetries'],
        pulumi.decodeBool,
      ),
      maxWaitDuration: pulumi.decodeOptionalInput(
        map['maxWaitDuration'],
        pulumi.decodeString,
      ),
      restartJobOnWorkerRestart: pulumi.decodeOptionalInput(
        map['restartJobOnWorkerRestart'],
        pulumi.decodeBool,
      ),
      strategy: pulumi.decodeOptionalInput(
        map['strategy'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
