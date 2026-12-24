// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_machine_types_machine_type_accelerator.dart';
import 'get_machine_types_machine_type_bundled_local_ssd.dart';
import 'get_machine_types_machine_type_deprecated.dart';

class const GetMachineTypesMachineType({
  /// A list of accelerator configurations assigned to this machine type. Structure is documented below.
  required final pulumi.Input<List<GetMachineTypesMachineTypeAccelerator>>
  accelerators,

  /// The architecture of the machine type, either `X86_64` or `ARM64` when reported by the API. May be empty for legacy machine types.
  required final pulumi.Input<String> architecture,

  /// (Beta) The configuration of bundled local SSD for the machine type. Structure is documented below.
  required final pulumi.Input<List<GetMachineTypesMachineTypeBundledLocalSsd>>
  bundledLocalSsds,

  /// The deprecation status associated with this machine type. Structure is documented below.
  required final pulumi.Input<List<GetMachineTypesMachineTypeDeprecated>>
  deprecateds,

  /// A textual description of the machine type.
  required final pulumi.Input<String> description,

  /// The number of virtual CPUs that are available to the instance.
  required final pulumi.Input<int> guestCpus,

  /// Whether this machine type has a shared CPU.
  required final pulumi.Input<bool> isSharedCpus,

  /// The maximum persistent disks allowed.
  required final pulumi.Input<int> maximumPersistentDisks,

  /// The maximum total persistent disks size (GB) allowed.
  required final pulumi.Input<int> maximumPersistentDisksSizeGb,

  /// The amount of physical memory available to the instance, defined in MB.
  required final pulumi.Input<int> memoryMb,

  /// The name of the machine type.
  required final pulumi.Input<String> name,

  /// The server-defined URL for the machine type.
  required final pulumi.Input<String> selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          pulumi.Input.mapInputValue<
            List<GetMachineTypesMachineTypeAccelerator>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  GetMachineTypesMachineTypeAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'architecture': architecture,
      'bundledLocalSsds':
          pulumi.Input.mapInputValue<
            List<GetMachineTypesMachineTypeBundledLocalSsd>,
            List<Map<String, dynamic>>
          >(
            bundledLocalSsds,
            (value) =>
                pulumi.Input.encodeList<
                  GetMachineTypesMachineTypeBundledLocalSsd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deprecateds':
          pulumi.Input.mapInputValue<
            List<GetMachineTypesMachineTypeDeprecated>,
            List<Map<String, dynamic>>
          >(
            deprecateds,
            (value) =>
                pulumi.Input.encodeList<
                  GetMachineTypesMachineTypeDeprecated,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'guestCpus': guestCpus,
      'isSharedCpus': isSharedCpus,
      'maximumPersistentDisks': maximumPersistentDisks,
      'maximumPersistentDisksSizeGb': maximumPersistentDisksSizeGb,
      'memoryMb': memoryMb,
      'name': name,
      'selfLink': selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMachineTypesMachineTypeAccelerator.fromMap,
        ),
      ),
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      bundledLocalSsds: pulumi.decodeInput(
        map['bundledLocalSsds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMachineTypesMachineTypeBundledLocalSsd.fromMap,
        ),
      ),
      deprecateds: pulumi.decodeInput(
        map['deprecateds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMachineTypesMachineTypeDeprecated.fromMap,
        ),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      guestCpus: pulumi.decodeInput(map['guestCpus'], pulumi.decodeInt),
      isSharedCpus: pulumi.decodeInput(map['isSharedCpus'], pulumi.decodeBool),
      maximumPersistentDisks: pulumi.decodeInput(
        map['maximumPersistentDisks'],
        pulumi.decodeInt,
      ),
      maximumPersistentDisksSizeGb: pulumi.decodeInput(
        map['maximumPersistentDisksSizeGb'],
        pulumi.decodeInt,
      ),
      memoryMb: pulumi.decodeInput(map['memoryMb'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
    );
  }
}
