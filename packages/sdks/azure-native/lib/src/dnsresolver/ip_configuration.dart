// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// IP configuration.
class IpConfiguration {
  /// Private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIpAddress;

  /// Private IP address allocation method.
  final pulumi.Input<dynamic>? privateIpAllocationMethod;

  /// The reference to the subnet bound to the IP configuration.
  final pulumi.Input<SubResource> subnet;

  /// Creates a new [IpConfiguration].
  /// [privateIpAddress] Private IP address of the IP configuration.
  /// [privateIpAllocationMethod] Private IP address allocation method.
  /// [subnet] The reference to the subnet bound to the IP configuration.
  new({
    this.privateIpAddress,
    pulumi.Input<dynamic>? privateIpAllocationMethod,
    required this.subnet,
  }) : privateIpAllocationMethod =
           privateIpAllocationMethod ?? pulumi.Input.fromValue('Dynamic');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIpAddress': ?privateIpAddress,
      'privateIpAllocationMethod': ?privateIpAllocationMethod,
      'subnet': pulumi.Input.mapInputValue<SubResource, Map<String, dynamic>>(
        subnet,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIpAllocationMethod'],
        (value) => value,
      ),
      subnet: pulumi.decodeObjectInput(map['subnet'], SubResource.fromMap),
    );
  }
}
