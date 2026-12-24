// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionalSecretsSecretRotation({
  /// Timestamp in UTC at which the secret is scheduled to rotate.
  required final pulumi.Input<String> nextRotationTime,

  /// The Duration between rotation notifications.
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
