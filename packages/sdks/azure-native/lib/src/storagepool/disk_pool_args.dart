// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk.dart';
import 'sku.dart';

/// {@template pulumi_storagepool_disk_pool_args_doc}
/// The set of arguments for DiskPool.
/// {@endtemplate}
/// {@macro pulumi_storagepool_disk_pool_args_doc}
class const DiskPoolArgs({
  /// List of additional capabilities for a Disk Pool.
  final pulumi.Input<List<String>?>? additionalCapabilities,

  /// Logical zone for Disk Pool resource; example: ["1"].
  final pulumi.Input<List<String>?>? availabilityZones,

  /// The name of the Disk Pool.
  final pulumi.Input<String?>? diskPoolName,

  /// List of Azure Managed Disks to attach to a Disk Pool.
  final pulumi.Input<List<Disk>?>? disks,

  /// The geo-location where the resource lives.
  final pulumi.Input<String?>? location,

  /// Azure resource id. Indicates if this resource is managed by another Azure resource.
  final pulumi.Input<String?>? managedBy,

  /// List of Azure resource ids that manage this resource.
  final pulumi.Input<List<String>?>? managedByExtended,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Determines the SKU of the Disk Pool
  required final pulumi.Input<Sku> sku,

  /// Azure Resource ID of a Subnet for the Disk Pool.
  required final pulumi.Input<String> subnetId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities': ?additionalCapabilities,
      'availabilityZones': ?availabilityZones,
      'diskPoolName': ?diskPoolName,
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<Disk>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) => pulumi.Input.encodeList<Disk, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'location': ?location,
      'managedBy': ?managedBy,
      'managedByExtended': ?managedByExtended,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'subnetId': subnetId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeOptionalInput(
        map['additionalCapabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      diskPoolName: pulumi.decodeOptionalInput(
        map['diskPoolName'],
        pulumi.decodeString,
      ),
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, Disk.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      managedByExtended: pulumi.decodeOptionalInput(
        map['managedByExtended'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
