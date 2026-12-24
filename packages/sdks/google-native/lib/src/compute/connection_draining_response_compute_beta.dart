// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message containing connection draining configuration.
class const ConnectionDrainingResponseComputeBeta({
  /// Configures a duration timeout for existing requests on a removed backend instance. For supported load balancers and protocols, as described in Enabling connection draining.
  required final pulumi.Input<int> drainingTimeoutSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'drainingTimeoutSec': drainingTimeoutSec};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drainingTimeoutSec: pulumi.decodeInput(
        map['drainingTimeoutSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
