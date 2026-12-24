// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolTimeoutSetting({
  /// Time after disconnection when a user is logged out of their WorkSpace. Must be between 1 and 36000.
  required final pulumi.Input<int> disconnectTimeoutInSeconds,

  /// Time after inactivity when a user is disconnected from their WorkSpace. Must be between 1 and 36000.
  required final pulumi.Input<int> idleDisconnectTimeoutInSeconds,

  /// Maximum time that a user can be connected to their WorkSpace. Must be between 1 and 432000.
  required final pulumi.Input<int> maxUserDurationInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disconnectTimeoutInSeconds': disconnectTimeoutInSeconds,
      'idleDisconnectTimeoutInSeconds': idleDisconnectTimeoutInSeconds,
      'maxUserDurationInSeconds': maxUserDurationInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disconnectTimeoutInSeconds: pulumi.decodeInput(
        map['disconnectTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      idleDisconnectTimeoutInSeconds: pulumi.decodeInput(
        map['idleDisconnectTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      maxUserDurationInSeconds: pulumi.decodeInput(
        map['maxUserDurationInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
