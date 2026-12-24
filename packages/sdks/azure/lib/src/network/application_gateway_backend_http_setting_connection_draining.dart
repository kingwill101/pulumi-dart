// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayBackendHttpSettingConnectionDraining({
  /// The number of seconds connection draining is active. Acceptable values are from `1` second to `3600` seconds.
  required final pulumi.Input<int> drainTimeoutSec,

  /// If connection draining is enabled or not.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drainTimeoutSec': drainTimeoutSec,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drainTimeoutSec: pulumi.decodeInput(
        map['drainTimeoutSec'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
