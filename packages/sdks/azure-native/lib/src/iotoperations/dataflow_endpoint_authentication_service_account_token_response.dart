// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service Account Token for BrokerAuthentication
class const DataflowEndpointAuthenticationServiceAccountTokenResponse({
  /// Audience of the service account. Optional, defaults to the broker internal service account audience.
  required final pulumi.Input<String> audience,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'audience': audience};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeInput(map['audience'], pulumi.decodeString),
    );
  }
}
