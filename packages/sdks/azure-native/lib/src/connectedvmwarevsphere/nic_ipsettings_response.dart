// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nic_ipaddress_settings_response.dart';

/// Defines the network interface ip settings.
class const NicIPSettingsResponse({
  /// Gets or sets the nic allocation method.
  final pulumi.Input<String?>? allocationMethod,

  /// Gets or sets the dns servers.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Gets or sets the gateway.
  final pulumi.Input<List<String>?>? gateway,

  /// Gets or sets the ip address for the nic.
  final pulumi.Input<String?>? ipAddress,

  /// Gets or sets the IP address information being reported for this NIC. This contains the same IPv4 information above plus IPV6 information.
  required final pulumi.Input<List<NicIPAddressSettingsResponse>> ipAddressInfo,

  /// Gets or sets the primary server.
  required final pulumi.Input<String> primaryWinsServer,

  /// Gets or sets the secondary server.
  required final pulumi.Input<String> secondaryWinsServer,

  /// Gets or sets the mask.
  final pulumi.Input<String?>? subnetMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationMethod': ?allocationMethod,
      'dnsServers': ?dnsServers,
      'gateway': ?gateway,
      'ipAddress': ?ipAddress,
      'ipAddressInfo':
          pulumi.Input.mapInputValue<
            List<NicIPAddressSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            ipAddressInfo,
            (value) =>
                pulumi.Input.encodeList<
                  NicIPAddressSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryWinsServer': primaryWinsServer,
      'secondaryWinsServer': secondaryWinsServer,
      'subnetMask': ?subnetMask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationMethod: pulumi.decodeOptionalInput(
        map['allocationMethod'],
        pulumi.decodeString,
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
      ipAddressInfo: pulumi.decodeInput(
        map['ipAddressInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          NicIPAddressSettingsResponse.fromMap,
        ),
      ),
      primaryWinsServer: pulumi.decodeInput(
        map['primaryWinsServer'],
        pulumi.decodeString,
      ),
      secondaryWinsServer: pulumi.decodeInput(
        map['secondaryWinsServer'],
        pulumi.decodeString,
      ),
      subnetMask: pulumi.decodeOptionalInput(
        map['subnetMask'],
        pulumi.decodeString,
      ),
    );
  }
}
