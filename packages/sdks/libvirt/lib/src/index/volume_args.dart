// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_backing_store.dart';
import 'volume_create.dart';
import 'volume_target.dart';

/// {@template pulumi_index_volume_volume_args_doc}
/// The set of arguments for Volume.
/// {@endtemplate}
/// {@macro pulumi_index_volume_volume_args_doc}
class const VolumeArgs({
  /// Initial volume allocation in bytes. Omit to use libvirt's default full allocation; set below capacity to request sparse allocation where supported.
  final pulumi.Input<double?>? allocation,

  /// Specifies the units for the allocated space in the storage volume.
  final pulumi.Input<String?>? allocationUnit,

  /// Backing store configuration for copy-on-write volumes
  final pulumi.Input<VolumeBackingStore?>? backingStore,

  /// Volume capacity in bytes (required unless using create.content)
  final pulumi.Input<double?>? capacity,

  /// Specifies the units for the total capacity in the storage volume.
  final pulumi.Input<String?>? capacityUnit,

  /// Volume creation options for initializing volume content from external sources
  final pulumi.Input<VolumeCreate?>? create,

  /// Sets the name for the storage volume, which must be unique within the pool.
  final pulumi.Input<String?>? name,

  /// Specifies the units for the physical size in the storage volume.
  final pulumi.Input<String?>? physicalUnit,

  /// Name of the storage pool where the volume will be created
  required final pulumi.Input<String> pool,
  final pulumi.Input<VolumeTarget?>? target,

  /// Specifies the type of the storage volume, allowing for distinction of different volume types.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocation': ?allocation,
      'allocationUnit': ?allocationUnit,
      'backingStore':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeBackingStore,
            Map<String, dynamic>
          >(backingStore, (value) => value.toMap()),
      'capacity': ?capacity,
      'capacityUnit': ?capacityUnit,
      'create':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeCreate,
            Map<String, dynamic>
          >(create, (value) => value.toMap()),
      'name': ?name,
      'physicalUnit': ?physicalUnit,
      'pool': pool,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocation: pulumi.decodeOptionalInput(
        map['allocation'],
        pulumi.decodeNumber,
      ),
      allocationUnit: pulumi.decodeOptionalInput(
        map['allocationUnit'],
        pulumi.decodeString,
      ),
      backingStore: pulumi.decodeOptionalObjectInput(
        map['backingStore'],
        VolumeBackingStore.fromMap,
      ),
      capacity: pulumi.decodeOptionalInput(
        map['capacity'],
        pulumi.decodeNumber,
      ),
      capacityUnit: pulumi.decodeOptionalInput(
        map['capacityUnit'],
        pulumi.decodeString,
      ),
      create: pulumi.decodeOptionalObjectInput(
        map['create'],
        VolumeCreate.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      physicalUnit: pulumi.decodeOptionalInput(
        map['physicalUnit'],
        pulumi.decodeString,
      ),
      pool: pulumi.decodeInput(map['pool'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        VolumeTarget.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
