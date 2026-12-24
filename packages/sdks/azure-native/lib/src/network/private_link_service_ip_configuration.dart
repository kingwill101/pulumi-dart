// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet.dart';

/// The private link service ip configuration.
class const PrivateLinkServiceIpConfiguration({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of private link service ip configuration.
  final pulumi.Input<String?>? name,

  /// Whether the ip configuration is primary or not.
  final pulumi.Input<bool?>? primary,

  /// The private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIPAddress,

  /// Whether the specific IP configuration is IPv4 or IPv6. Default is IPv4.
  final pulumi.Input<dynamic>? privateIPAddressVersion,

  /// The private IP address allocation method.
  final pulumi.Input<dynamic>? privateIPAllocationMethod,

  /// The reference to the subnet resource.
  final pulumi.Input<Subnet?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'primary': ?primary,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAddressVersion': ?privateIPAddressVersion,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<Subnet, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAddressVersion: pulumi.decodeOptionalInput(
        map['privateIPAddressVersion'],
        (value) => value,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        (value) => value,
      ),
      subnet: pulumi.decodeOptionalObjectInput(map['subnet'], Subnet.fromMap),
    );
  }
}
