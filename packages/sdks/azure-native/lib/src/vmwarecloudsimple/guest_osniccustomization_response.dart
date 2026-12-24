// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Guest OS nic customization
class const GuestOSNICCustomizationResponse({
  /// IP address allocation method
  final pulumi.Input<String?>? allocation,

  /// List of dns servers to use
  final pulumi.Input<List<String>?>? dnsServers,

  /// Gateway addresses assigned to nic
  final pulumi.Input<List<String>?>? gateway,

  /// Static ip address for nic
  final pulumi.Input<String?>? ipAddress,

  /// Network mask for nic
  final pulumi.Input<String?>? mask,

  /// primary WINS server for Windows
  final pulumi.Input<String?>? primaryWinsServer,

  /// secondary WINS server for Windows
  final pulumi.Input<String?>? secondaryWinsServer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocation': ?allocation,
      'dnsServers': ?dnsServers,
      'gateway': ?gateway,
      'ipAddress': ?ipAddress,
      'mask': ?mask,
      'primaryWinsServer': ?primaryWinsServer,
      'secondaryWinsServer': ?secondaryWinsServer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocation: pulumi.decodeOptionalInput(
        map['allocation'],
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
      mask: pulumi.decodeOptionalInput(map['mask'], pulumi.decodeString),
      primaryWinsServer: pulumi.decodeOptionalInput(
        map['primaryWinsServer'],
        pulumi.decodeString,
      ),
      secondaryWinsServer: pulumi.decodeOptionalInput(
        map['secondaryWinsServer'],
        pulumi.decodeString,
      ),
    );
  }
}
