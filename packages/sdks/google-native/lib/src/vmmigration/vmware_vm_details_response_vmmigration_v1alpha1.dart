// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VmwareVmDetails describes a VM in vCenter.
class const VmwareVmDetailsResponseVmmigrationV1alpha1({
  /// The VM Boot Option.
  required final pulumi.Input<String> bootOption,

  /// The total size of the storage allocated to the VM in MB.
  required final pulumi.Input<String> committedStorage,

  /// The total size of the storage allocated to the VM in MB.
  required final pulumi.Input<String> committedStorageMb,

  /// The number of cpus in the VM.
  required final pulumi.Input<int> cpuCount,

  /// The descriptive name of the vCenter's datacenter this VM is contained in.
  required final pulumi.Input<String> datacenterDescription,

  /// The id of the vCenter's datacenter this VM is contained in.
  required final pulumi.Input<String> datacenterId,

  /// The number of disks the VM has.
  required final pulumi.Input<int> diskCount,

  /// The display name of the VM. Note that this is not necessarily unique.
  required final pulumi.Input<String> displayName,

  /// The VM's OS. See for example https://vdc-repo.vmware.com/vmwb-repository/dcr-public/da47f910-60ac-438b-8b9b-6122f4d14524/16b7274a-bf8b-4b4c-a05e-746f2aa93c8c/doc/vim.vm.GuestOsDescriptor.GuestOsIdentifier.html for types of strings this might hold.
  required final pulumi.Input<String> guestDescription,

  /// The size of the memory of the VM in MB.
  required final pulumi.Input<int> memoryMb,

  /// The power state of the VM at the moment list was taken.
  required final pulumi.Input<String> powerState,

  /// The unique identifier of the VM in vCenter.
  required final pulumi.Input<String> uuid,

  /// The VM's id in the source (note that this is not the MigratingVm's id). This is the moref id of the VM.
  required final pulumi.Input<String> vmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootOption': bootOption,
      'committedStorage': committedStorage,
      'committedStorageMb': committedStorageMb,
      'cpuCount': cpuCount,
      'datacenterDescription': datacenterDescription,
      'datacenterId': datacenterId,
      'diskCount': diskCount,
      'displayName': displayName,
      'guestDescription': guestDescription,
      'memoryMb': memoryMb,
      'powerState': powerState,
      'uuid': uuid,
      'vmId': vmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootOption: pulumi.decodeInput(map['bootOption'], pulumi.decodeString),
      committedStorage: pulumi.decodeInput(
        map['committedStorage'],
        pulumi.decodeString,
      ),
      committedStorageMb: pulumi.decodeInput(
        map['committedStorageMb'],
        pulumi.decodeString,
      ),
      cpuCount: pulumi.decodeInput(map['cpuCount'], pulumi.decodeInt),
      datacenterDescription: pulumi.decodeInput(
        map['datacenterDescription'],
        pulumi.decodeString,
      ),
      datacenterId: pulumi.decodeInput(
        map['datacenterId'],
        pulumi.decodeString,
      ),
      diskCount: pulumi.decodeInput(map['diskCount'], pulumi.decodeInt),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      guestDescription: pulumi.decodeInput(
        map['guestDescription'],
        pulumi.decodeString,
      ),
      memoryMb: pulumi.decodeInput(map['memoryMb'], pulumi.decodeInt),
      powerState: pulumi.decodeInput(map['powerState'], pulumi.decodeString),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
      vmId: pulumi.decodeInput(map['vmId'], pulumi.decodeString),
    );
  }
}
