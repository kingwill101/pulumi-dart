// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayBackendHttpSettingConnectionDraining({
  /// The number of seconds connection draining is active.
  required final pulumi.Input<int> drainTimeoutSec,

  /// Is the Web Application Firewall enabled?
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
