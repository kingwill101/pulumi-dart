// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The lifecycle configuration properties of a session in the dynamic session pool
class const LifecycleConfigurationResponse({
  /// The cooldown period of a session in seconds when the lifecycle type is 'Timed'.
  final pulumi.Input<int?>? cooldownPeriodInSeconds,

  /// The lifecycle type of the session pool.
  final pulumi.Input<String?>? lifecycleType,

  /// The maximum alive period of a session in seconds when the lifecycle type is 'OnContainerExit'.
  final pulumi.Input<int?>? maxAlivePeriodInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cooldownPeriodInSeconds': ?cooldownPeriodInSeconds,
      'lifecycleType': ?lifecycleType,
      'maxAlivePeriodInSeconds': ?maxAlivePeriodInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cooldownPeriodInSeconds: pulumi.decodeOptionalInput(
        map['cooldownPeriodInSeconds'],
        pulumi.decodeInt,
      ),
      lifecycleType: pulumi.decodeOptionalInput(
        map['lifecycleType'],
        pulumi.decodeString,
      ),
      maxAlivePeriodInSeconds: pulumi.decodeOptionalInput(
        map['maxAlivePeriodInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
