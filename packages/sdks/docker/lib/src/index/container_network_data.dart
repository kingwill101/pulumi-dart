// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerNetworkData({
  /// The network gateway of the container.
  final pulumi.Input<String?>? gateway,

  /// The IPV6 address of the container.
  final pulumi.Input<String?>? globalIpv6Address,

  /// The IPV6 prefix length address of the container.
  final pulumi.Input<int?>? globalIpv6PrefixLength,

  /// The IP address of the container.
  final pulumi.Input<String?>? ipAddress,

  /// The IP prefix length of the container.
  final pulumi.Input<int?>? ipPrefixLength,

  /// The IPV6 gateway of the container.
  final pulumi.Input<String?>? ipv6Gateway,

  /// The MAC address of the container.
  final pulumi.Input<String?>? macAddress,

  /// The name of the network
  final pulumi.Input<String?>? networkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gateway': ?gateway,
      'globalIpv6Address': ?globalIpv6Address,
      'globalIpv6PrefixLength': ?globalIpv6PrefixLength,
      'ipAddress': ?ipAddress,
      'ipPrefixLength': ?ipPrefixLength,
      'ipv6Gateway': ?ipv6Gateway,
      'macAddress': ?macAddress,
      'networkName': ?networkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      globalIpv6Address: pulumi.decodeOptionalInput(
        map['globalIpv6Address'],
        pulumi.decodeString,
      ),
      globalIpv6PrefixLength: pulumi.decodeOptionalInput(
        map['globalIpv6PrefixLength'],
        pulumi.decodeInt,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipPrefixLength: pulumi.decodeOptionalInput(
        map['ipPrefixLength'],
        pulumi.decodeInt,
      ),
      ipv6Gateway: pulumi.decodeOptionalInput(
        map['ipv6Gateway'],
        pulumi.decodeString,
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      networkName: pulumi.decodeOptionalInput(
        map['networkName'],
        pulumi.decodeString,
      ),
    );
  }
}
