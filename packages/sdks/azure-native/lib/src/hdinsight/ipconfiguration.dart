// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_id.dart';

/// The ip configurations for the private link service.
class const IPConfiguration({
  /// The name of private link IP configuration.
  required final pulumi.Input<String> name,

  /// Indicates whether this IP configuration is primary for the corresponding NIC.
  final pulumi.Input<bool?>? primary,

  /// The IP address.
  final pulumi.Input<String?>? privateIPAddress,

  /// The method that private IP address is allocated.
  final pulumi.Input<dynamic>? privateIPAllocationMethod,

  /// The subnet resource id.
  final pulumi.Input<ResourceId?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'primary': ?primary,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<ResourceId, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        (value) => value,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        ResourceId.fromMap,
      ),
    );
  }
}
