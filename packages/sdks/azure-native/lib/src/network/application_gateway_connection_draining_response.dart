// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection draining allows open connections to a backend server to be active for a specified time after the backend server got removed from the configuration.
class const ApplicationGatewayConnectionDrainingResponse({
  /// The number of seconds connection draining is active. Acceptable values are from 1 second to 3600 seconds.
  required final pulumi.Input<int> drainTimeoutInSec,

  /// Whether connection draining is enabled or not.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drainTimeoutInSec': drainTimeoutInSec,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drainTimeoutInSec: pulumi.decodeInput(
        map['drainTimeoutInSec'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
