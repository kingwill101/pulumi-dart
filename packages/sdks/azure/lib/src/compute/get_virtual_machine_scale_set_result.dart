// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_machine_scale_set_identity.dart';
import 'get_virtual_machine_scale_set_instance.dart';
import 'get_virtual_machine_scale_set_network_interface.dart';

/// Result data returned by getVirtualMachineScaleSet.
class const GetVirtualMachineScaleSetResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetVirtualMachineScaleSetIdentity>? identities,

  /// A list of `instances` blocks as defined below.
  final List<GetVirtualMachineScaleSetInstance>? instances,

  /// The Azure Region in which this Virtual Machine Scale Set exists.
  final String? location,

  /// The name of the public IP address configuration
  final String? name,

  /// A list of `networkInterface` blocks as defined below.
  final List<GetVirtualMachineScaleSetNetworkInterface>? networkInterfaces,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualMachineScaleSetIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'instances': ?switch (instances) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualMachineScaleSetInstance,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVirtualMachineScaleSetNetworkInterface,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualMachineScaleSetIdentity.fromMap,
        ),
      ),
      instances: pulumi.decodeOptional(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualMachineScaleSetInstance.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualMachineScaleSetNetworkInterface.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
