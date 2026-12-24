// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Configuration of a VPN Gateway Resource.
class const VpnGatewayIpConfigurationResponse({
  /// The identifier of the IP configuration for a VPN Gateway.
  final pulumi.Input<String?>? id,

  /// The private IP address of this IP configuration.
  final pulumi.Input<String?>? privateIpAddress,

  /// The public IP address of this IP configuration.
  final pulumi.Input<String?>? publicIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'privateIpAddress': ?privateIpAddress,
      'publicIpAddress': ?publicIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeOptionalInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
