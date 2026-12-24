// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scale configuration.
class const ScaleConfigurationResponse({
  /// The maximum count of sessions at the same time.
  final pulumi.Input<int?>? maxConcurrentSessions,

  /// The minimum count of ready session instances.
  final pulumi.Input<int?>? readySessionInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxConcurrentSessions': ?maxConcurrentSessions,
      'readySessionInstances': ?readySessionInstances,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConcurrentSessions: pulumi.decodeOptionalInput(
        map['maxConcurrentSessions'],
        pulumi.decodeInt,
      ),
      readySessionInstances: pulumi.decodeOptionalInput(
        map['readySessionInstances'],
        pulumi.decodeInt,
      ),
    );
  }
}
