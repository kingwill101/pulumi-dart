// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network and credentials configuration currently applied to terminal server.
class const TerminalServerConfigurationResponse({
  /// ARM Resource ID used for the NetworkDevice.
  required final pulumi.Input<String> networkDeviceId,

  /// Password for the terminal server connection.
  required final pulumi.Input<String> password,

  /// IPv4 Address Prefix.
  required final pulumi.Input<String> primaryIpv4Prefix,

  /// IPv6 Address Prefix.
  final pulumi.Input<String?>? primaryIpv6Prefix,

  /// Secondary IPv4 Address Prefix.
  required final pulumi.Input<String> secondaryIpv4Prefix,

  /// Secondary IPv6 Address Prefix.
  final pulumi.Input<String?>? secondaryIpv6Prefix,

  /// Serial Number of Terminal server.
  final pulumi.Input<String?>? serialNumber,

  /// Username for the terminal server connection.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkDeviceId': networkDeviceId,
      'password': password,
      'primaryIpv4Prefix': primaryIpv4Prefix,
      'primaryIpv6Prefix': ?primaryIpv6Prefix,
      'secondaryIpv4Prefix': secondaryIpv4Prefix,
      'secondaryIpv6Prefix': ?secondaryIpv6Prefix,
      'serialNumber': ?serialNumber,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkDeviceId: pulumi.decodeInput(
        map['networkDeviceId'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      primaryIpv4Prefix: pulumi.decodeInput(
        map['primaryIpv4Prefix'],
        pulumi.decodeString,
      ),
      primaryIpv6Prefix: pulumi.decodeOptionalInput(
        map['primaryIpv6Prefix'],
        pulumi.decodeString,
      ),
      secondaryIpv4Prefix: pulumi.decodeInput(
        map['secondaryIpv4Prefix'],
        pulumi.decodeString,
      ),
      secondaryIpv6Prefix: pulumi.decodeOptionalInput(
        map['secondaryIpv6Prefix'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
