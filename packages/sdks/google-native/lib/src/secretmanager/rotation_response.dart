// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The rotation time and period for a Secret. At next_rotation_time, Secret Manager will send a Pub/Sub notification to the topics configured on the Secret. Secret.topics must be set to configure rotation.
class const RotationResponse({
  /// Optional. Timestamp in UTC at which the Secret is scheduled to rotate. Cannot be set to less than 300s (5 min) in the future and at most 3153600000s (100 years). next_rotation_time MUST be set if rotation_period is set.
  required final pulumi.Input<String> nextRotationTime,

  /// Input only. The Duration between rotation notifications. Must be in seconds and at least 3600s (1h) and at most 3153600000s (100 years). If rotation_period is set, next_rotation_time must be set. next_rotation_time will be advanced by this period when the service automatically sends rotation notifications.
  required final pulumi.Input<String> rotationPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextRotationTime': nextRotationTime,
      'rotationPeriod': rotationPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextRotationTime: pulumi.decodeInput(
        map['nextRotationTime'],
        pulumi.decodeString,
      ),
      rotationPeriod: pulumi.decodeInput(
        map['rotationPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
