// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_orchestrated_virtual_machine_scale_set_identity.dart';
import 'get_orchestrated_virtual_machine_scale_set_network_interface.dart';
import 'get_orchestrated_virtual_machine_scale_set_sku_profile.dart';

/// Result data returned by getOrchestratedVirtualMachineScaleSet.
class const GetOrchestratedVirtualMachineScaleSetResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetOrchestratedVirtualMachineScaleSetIdentity>? identities,

  /// The Azure Region in which this Orchestrated Virtual Machine Scale Set exists.
  final String? location,

  /// The name of the VM size.
  final String? name,

  /// A list of `networkInterface` blocks as defined below.
  final List<GetOrchestratedVirtualMachineScaleSetNetworkInterface>?
  networkInterfaces,
  final String? resourceGroupName,

  /// A `skuProfile` block as defined below.
  final List<GetOrchestratedVirtualMachineScaleSetSkuProfile>? skuProfiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOrchestratedVirtualMachineScaleSetIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOrchestratedVirtualMachineScaleSetNetworkInterface,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'skuProfiles': ?switch (skuProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOrchestratedVirtualMachineScaleSetSkuProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrchestratedVirtualMachineScaleSetIdentity.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrchestratedVirtualMachineScaleSetNetworkInterface.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuProfiles: pulumi.decodeOptional(
        map['skuProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrchestratedVirtualMachineScaleSetSkuProfile.fromMap,
        ),
      ),
    );
  }
}
