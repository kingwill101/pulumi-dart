// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the network interface ip settings.
class const NicIPSettings({
  /// Gets or sets the nic allocation method.
  final pulumi.Input<dynamic>? allocationMethod,

  /// Gets or sets the dns servers.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Gets or sets the gateway.
  final pulumi.Input<List<String>?>? gateway,

  /// Gets or sets the ip address for the nic.
  final pulumi.Input<String?>? ipAddress,

  /// Gets or sets the mask.
  final pulumi.Input<String?>? subnetMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationMethod': ?allocationMethod,
      'dnsServers': ?dnsServers,
      'gateway': ?gateway,
      'ipAddress': ?ipAddress,
      'subnetMask': ?subnetMask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationMethod: pulumi.decodeOptionalInput(
        map['allocationMethod'],
        (value) => value,
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gateway: pulumi.decodeOptionalInput(
        map['gateway'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      subnetMask: pulumi.decodeOptionalInput(
        map['subnetMask'],
        pulumi.decodeString,
      ),
    );
  }
}
