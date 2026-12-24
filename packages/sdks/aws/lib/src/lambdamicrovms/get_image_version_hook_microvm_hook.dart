// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageVersionHookMicrovmHook({
  /// Whether the resume hook is `ENABLED` or `DISABLED`.
  required final pulumi.Input<String> resume,

  /// Maximum time in seconds for the resume hook to complete.
  required final pulumi.Input<int> resumeTimeoutInSeconds,

  /// Whether the run hook is `ENABLED` or `DISABLED`.
  required final pulumi.Input<String> run,

  /// Maximum time in seconds for the run hook to complete.
  required final pulumi.Input<int> runTimeoutInSeconds,

  /// Whether the suspend hook is `ENABLED` or `DISABLED`.
  required final pulumi.Input<String> suspend,

  /// Maximum time in seconds for the suspend hook to complete.
  required final pulumi.Input<int> suspendTimeoutInSeconds,

  /// Whether the terminate hook is `ENABLED` or `DISABLED`.
  required final pulumi.Input<String> terminate,

  /// Maximum time in seconds for the terminate hook to complete.
  required final pulumi.Input<int> terminateTimeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resume': resume,
      'resumeTimeoutInSeconds': resumeTimeoutInSeconds,
      'run': run,
      'runTimeoutInSeconds': runTimeoutInSeconds,
      'suspend': suspend,
      'suspendTimeoutInSeconds': suspendTimeoutInSeconds,
      'terminate': terminate,
      'terminateTimeoutInSeconds': terminateTimeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resume: pulumi.decodeInput(map['resume'], pulumi.decodeString),
      resumeTimeoutInSeconds: pulumi.decodeInput(
        map['resumeTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      run: pulumi.decodeInput(map['run'], pulumi.decodeString),
      runTimeoutInSeconds: pulumi.decodeInput(
        map['runTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      suspend: pulumi.decodeInput(map['suspend'], pulumi.decodeString),
      suspendTimeoutInSeconds: pulumi.decodeInput(
        map['suspendTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      terminate: pulumi.decodeInput(map['terminate'], pulumi.decodeString),
      terminateTimeoutInSeconds: pulumi.decodeInput(
        map['terminateTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
