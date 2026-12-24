// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet.dart';

/// Properties of route target address
class const RouteTargetAddressPropertiesFormat({
  /// The private IPv4 or IPv6 address of the service gateway route target address.
  final pulumi.Input<String?>? privateIPAddress,

  /// The Private IP allocation method.
  final pulumi.Input<dynamic>? privateIPAllocationMethod,

  /// The reference to the subnet resource.
  final pulumi.Input<Subnet?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIPAddress': ?privateIPAddress,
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
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        (value) => value,
      ),
      subnet: pulumi.decodeOptionalObjectInput(map['subnet'], Subnet.fromMap),
    );
  }
}
