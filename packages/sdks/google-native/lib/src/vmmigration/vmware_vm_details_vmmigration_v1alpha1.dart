// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_vm_details_power_state_vmmigration_v1alpha1.dart';

/// VmwareVmDetails describes a VM in vCenter.
class const VmwareVmDetailsVmmigrationV1alpha1({
  /// The total size of the storage allocated to the VM in MB.
  final pulumi.Input<String?>? committedStorage,

  /// The total size of the storage allocated to the VM in MB.
  final pulumi.Input<String?>? committedStorageMb,

  /// The number of cpus in the VM.
  final pulumi.Input<int?>? cpuCount,

  /// The descriptive name of the vCenter's datacenter this VM is contained in.
  final pulumi.Input<String?>? datacenterDescription,

  /// The id of the vCenter's datacenter this VM is contained in.
  final pulumi.Input<String?>? datacenterId,

  /// The number of disks the VM has.
  final pulumi.Input<int?>? diskCount,

  /// The display name of the VM. Note that this is not necessarily unique.
  final pulumi.Input<String?>? displayName,

  /// The VM's OS. See for example https://vdc-repo.vmware.com/vmwb-repository/dcr-public/da47f910-60ac-438b-8b9b-6122f4d14524/16b7274a-bf8b-4b4c-a05e-746f2aa93c8c/doc/vim.vm.GuestOsDescriptor.GuestOsIdentifier.html for types of strings this might hold.
  final pulumi.Input<String?>? guestDescription,

  /// The size of the memory of the VM in MB.
  final pulumi.Input<int?>? memoryMb,

  /// The power state of the VM at the moment list was taken.
  final pulumi.Input<VmwareVmDetailsPowerStateVmmigrationV1alpha1?>? powerState,

  /// The unique identifier of the VM in vCenter.
  final pulumi.Input<String?>? uuid,

  /// The VM's id in the source (note that this is not the MigratingVm's id). This is the moref id of the VM.
  final pulumi.Input<String?>? vmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'committedStorage': ?committedStorage,
      'committedStorageMb': ?committedStorageMb,
      'cpuCount': ?cpuCount,
      'datacenterDescription': ?datacenterDescription,
      'datacenterId': ?datacenterId,
      'diskCount': ?diskCount,
      'displayName': ?displayName,
      'guestDescription': ?guestDescription,
      'memoryMb': ?memoryMb,
      'powerState':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareVmDetailsPowerStateVmmigrationV1alpha1,
            String
          >(powerState, (value) => value.wireValue),
      'uuid': ?uuid,
      'vmId': ?vmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      committedStorage: pulumi.decodeOptionalInput(
        map['committedStorage'],
        pulumi.decodeString,
      ),
      committedStorageMb: pulumi.decodeOptionalInput(
        map['committedStorageMb'],
        pulumi.decodeString,
      ),
      cpuCount: pulumi.decodeOptionalInput(map['cpuCount'], pulumi.decodeInt),
      datacenterDescription: pulumi.decodeOptionalInput(
        map['datacenterDescription'],
        pulumi.decodeString,
      ),
      datacenterId: pulumi.decodeOptionalInput(
        map['datacenterId'],
        pulumi.decodeString,
      ),
      diskCount: pulumi.decodeOptionalInput(map['diskCount'], pulumi.decodeInt),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      guestDescription: pulumi.decodeOptionalInput(
        map['guestDescription'],
        pulumi.decodeString,
      ),
      memoryMb: pulumi.decodeOptionalInput(map['memoryMb'], pulumi.decodeInt),
      powerState: pulumi.decodeEnumOptionalInput(
        map['powerState'],
        VmwareVmDetailsPowerStateVmmigrationV1alpha1.fromValue,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      vmId: pulumi.decodeOptionalInput(map['vmId'], pulumi.decodeString),
    );
  }
}
