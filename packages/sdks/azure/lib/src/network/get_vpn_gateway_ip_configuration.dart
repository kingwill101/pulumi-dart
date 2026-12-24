// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpnGatewayIpConfiguration({
  /// The identifier of the IP configuration for the VPN Gateway.
  required final pulumi.Input<String> id,

  /// The private IP address of this IP configuration.
  required final pulumi.Input<String> privateIpAddress,

  /// The public IP address of this IP configuration.
  required final pulumi.Input<String> publicIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'privateIpAddress': privateIpAddress,
      'publicIpAddress': publicIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
