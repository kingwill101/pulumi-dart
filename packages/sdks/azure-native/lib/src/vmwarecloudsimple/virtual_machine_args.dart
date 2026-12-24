// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_oscustomization.dart';
import 'resource_pool.dart';
import 'virtual_disk.dart';
import 'virtual_nic.dart';

/// {@template pulumi_vmwarecloudsimple_virtual_machine_args_doc}
/// The set of arguments for VirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_vmwarecloudsimple_virtual_machine_args_doc}
class const VirtualMachineArgs({
  /// The amount of memory
  required final pulumi.Input<int> amountOfRam,

  /// Virtual machine properties
  final pulumi.Input<GuestOSCustomization?>? customization,

  /// The list of Virtual Disks
  final pulumi.Input<List<VirtualDisk>?>? disks,

  /// Expose Guest OS or not
  final pulumi.Input<bool?>? exposeToGuestVM,

  /// Azure region
  final pulumi.Input<String?>? location,

  /// The list of Virtual NICs
  final pulumi.Input<List<VirtualNic>?>? nics,

  /// The number of CPU cores
  required final pulumi.Input<int> numberOfCores,

  /// Password for login. Deprecated - use customization property
  final pulumi.Input<String?>? password,

  /// Private Cloud Id
  required final pulumi.Input<String> privateCloudId,

  /// The name of the resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Virtual Machines Resource Pool
  final pulumi.Input<ResourcePool?>? resourcePool,

  /// The list of tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// Virtual Machine Template Id
  final pulumi.Input<String?>? templateId,

  /// Username for login. Deprecated - use customization property
  final pulumi.Input<String?>? username,

  /// The list of Virtual VSphere Networks
  final pulumi.Input<List<String>?>? vSphereNetworks,

  /// virtual machine name
  final pulumi.Input<String?>? virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amountOfRam': amountOfRam,
      'customization':
          ?pulumi.Input.mapOptionalInputValue<
            GuestOSCustomization,
            Map<String, dynamic>
          >(customization, (value) => value.toMap()),
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualDisk>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<VirtualDisk, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'exposeToGuestVM': ?exposeToGuestVM,
      'location': ?location,
      'nics':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNic>,
            List<Map<String, dynamic>>
          >(
            nics,
            (value) =>
                pulumi.Input.encodeList<VirtualNic, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'numberOfCores': numberOfCores,
      'password': ?password,
      'privateCloudId': privateCloudId,
      'resourceGroupName': resourceGroupName,
      'resourcePool':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePool,
            Map<String, dynamic>
          >(resourcePool, (value) => value.toMap()),
      'tags': ?tags,
      'templateId': ?templateId,
      'username': ?username,
      'vSphereNetworks': ?vSphereNetworks,
      'virtualMachineName': ?virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amountOfRam: pulumi.decodeInput(map['amountOfRam'], pulumi.decodeInt),
      customization: pulumi.decodeOptionalObjectInput(
        map['customization'],
        GuestOSCustomization.fromMap,
      ),
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, VirtualDisk.fromMap),
      ),
      exposeToGuestVM: pulumi.decodeOptionalInput(
        map['exposeToGuestVM'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      nics: pulumi.decodeOptionalInput(
        map['nics'],
        (value) => pulumi.decodeObjectList(value, VirtualNic.fromMap),
      ),
      numberOfCores: pulumi.decodeInput(map['numberOfCores'], pulumi.decodeInt),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      privateCloudId: pulumi.decodeInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourcePool: pulumi.decodeOptionalObjectInput(
        map['resourcePool'],
        ResourcePool.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
      vSphereNetworks: pulumi.decodeOptionalInput(
        map['vSphereNetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualMachineName: pulumi.decodeOptionalInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
