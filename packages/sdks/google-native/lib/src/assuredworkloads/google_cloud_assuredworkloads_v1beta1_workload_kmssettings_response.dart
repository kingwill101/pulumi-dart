// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings specific to the Key Management Service.
class const GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettingsResponse({
  /// Input only. Immutable. The time at which the Key Management Service will automatically create a new version of the crypto key and mark it as the primary.
  required final pulumi.Input<String> nextRotationTime,

  /// Input only. Immutable. [next_rotation_time] will be advanced by this period when the Key Management Service automatically rotates a key. Must be at least 24 hours and at most 876,000 hours.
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
