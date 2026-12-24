// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GatewayCustomBgpIpAddressIpConfiguration for a virtual network gateway connection.
class const GatewayCustomBgpIpAddressIpConfigurationResponse({
  /// The custom BgpPeeringAddress which belongs to IpconfigurationId.
  required final pulumi.Input<String> customBgpIpAddress,

  /// The IpconfigurationId of ipconfiguration which belongs to gateway.
  required final pulumi.Input<String> ipConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customBgpIpAddress': customBgpIpAddress,
      'ipConfigurationId': ipConfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customBgpIpAddress: pulumi.decodeInput(
        map['customBgpIpAddress'],
        pulumi.decodeString,
      ),
      ipConfigurationId: pulumi.decodeInput(
        map['ipConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
