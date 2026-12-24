// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_machine_identity.dart';

/// Result data returned by getVirtualMachine.
class const GetVirtualMachineResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetVirtualMachineIdentity>? identities,
  final String? location,
  final String? name,

  /// The power state of the virtual machine.
  final String? powerState,

  /// The Primary Private IP Address assigned to this Virtual Machine.
  final String? privateIpAddress,

  /// A list of Private IP Addresses assigned to this Virtual Machine.
  final List<String>? privateIpAddresses,

  /// The Primary Public IP Address assigned to this Virtual Machine.
  final String? publicIpAddress,

  /// A list of the Public IP Addresses assigned to this Virtual Machine.
  final List<String>? publicIpAddresses,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualMachineIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'powerState': ?powerState,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddresses': ?privateIpAddresses,
      'publicIpAddress': ?publicIpAddress,
      'publicIpAddresses': ?publicIpAddresses,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetVirtualMachineIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      powerState: pulumi.decodeOptional(map['powerState'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptional(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddresses: pulumi.decodeOptional(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpAddress: pulumi.decodeOptional(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeOptional(
        map['publicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
