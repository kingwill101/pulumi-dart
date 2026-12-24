// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnGatewayConnectionVpnLinkCustomBgpAddress({
  /// The custom bgp ip address which belongs to the IP Configuration.
  required final pulumi.Input<String> ipAddress,

  /// The ID of the IP Configuration which belongs to the VPN Gateway.
  required final pulumi.Input<String> ipConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'ipConfigurationId': ipConfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      ipConfigurationId: pulumi.decodeInput(
        map['ipConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
