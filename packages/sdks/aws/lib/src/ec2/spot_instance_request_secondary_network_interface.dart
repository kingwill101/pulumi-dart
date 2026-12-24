// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpotInstanceRequestSecondaryNetworkInterface({
  /// Whether the network interface should be destroyed when the instance is terminated. Defaults to `true`. Forces replacement.
  final pulumi.Input<bool?>? deleteOnTermination,

  /// Device index for the network interface attachment. Defaults to `0`. Forces replacement.
  final pulumi.Input<int?>? deviceIndex,

  /// Type of network interface. Currently only `secondary` is supported. Defaults to `secondary`. Forces replacement.
  final pulumi.Input<String?>? interfaceType,
  final pulumi.Input<String?>? macAddress,

  /// Network card index for the interface. Each network card can have one secondary interface. Forces replacement.
  required final pulumi.Input<int> networkCardIndex,

  /// Number of private IP addresses to assign to the network interface. Defaults to `1`. Forces replacement.
  final pulumi.Input<int?>? privateIpAddressCount,

  /// List of private IP addresses to assign to the network interface. If not specified, AWS will automatically assign IP addresses based on `privateIpAddressCount`. Forces replacement.
  final pulumi.Input<List<String>?>? privateIpAddresses,
  final pulumi.Input<String?>? secondaryInterfaceId,
  final pulumi.Input<String?>? secondaryNetworkId,

  /// ID of the secondary subnet in which to create the network interface. Forces replacement.
  required final pulumi.Input<String> secondarySubnetId,

  /// Controls if traffic is routed to the instance when the destination address does not match the instance. Used for NAT or VPNs. Defaults true.
  final pulumi.Input<bool?>? sourceDestCheck,
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': ?deleteOnTermination,
      'deviceIndex': ?deviceIndex,
      'interfaceType': ?interfaceType,
      'macAddress': ?macAddress,
      'networkCardIndex': networkCardIndex,
      'privateIpAddressCount': ?privateIpAddressCount,
      'privateIpAddresses': ?privateIpAddresses,
      'secondaryInterfaceId': ?secondaryInterfaceId,
      'secondaryNetworkId': ?secondaryNetworkId,
      'secondarySubnetId': secondarySubnetId,
      'sourceDestCheck': ?sourceDestCheck,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      deviceIndex: pulumi.decodeOptionalInput(
        map['deviceIndex'],
        pulumi.decodeInt,
      ),
      interfaceType: pulumi.decodeOptionalInput(
        map['interfaceType'],
        pulumi.decodeString,
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      networkCardIndex: pulumi.decodeInput(
        map['networkCardIndex'],
        pulumi.decodeInt,
      ),
      privateIpAddressCount: pulumi.decodeOptionalInput(
        map['privateIpAddressCount'],
        pulumi.decodeInt,
      ),
      privateIpAddresses: pulumi.decodeOptionalInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secondaryInterfaceId: pulumi.decodeOptionalInput(
        map['secondaryInterfaceId'],
        pulumi.decodeString,
      ),
      secondaryNetworkId: pulumi.decodeOptionalInput(
        map['secondaryNetworkId'],
        pulumi.decodeString,
      ),
      secondarySubnetId: pulumi.decodeInput(
        map['secondarySubnetId'],
        pulumi.decodeString,
      ),
      sourceDestCheck: pulumi.decodeOptionalInput(
        map['sourceDestCheck'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
