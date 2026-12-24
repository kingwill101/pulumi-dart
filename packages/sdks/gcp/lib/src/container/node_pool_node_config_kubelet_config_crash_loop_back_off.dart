// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodePoolNodeConfigKubeletConfigCrashLoopBackOff({
  /// The maximum duration the backoff delay can accrue to for container restarts.
  final pulumi.Input<String?>? maxContainerRestartPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxContainerRestartPeriod': ?maxContainerRestartPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxContainerRestartPeriod: pulumi.decodeOptionalInput(
        map['maxContainerRestartPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
