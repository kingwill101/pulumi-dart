// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message contains the routing information to direct traffic to the proxy server.
class const GoogleCloudBeyondcorpPartnerservicesV1alphaRoutingInfoResponse({
  /// Proxy Auto-Configuration (PAC) URI.
  required final pulumi.Input<String> pacUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pacUri': pacUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(pacUri: pulumi.decodeInput(map['pacUri'], pulumi.decodeString));
  }
}
