// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devtestlab_disk_args_doc}
/// The set of arguments for Disk.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_disk_args_doc}
class const DiskArgs({
  /// When backed by a blob, the name of the VHD blob without extension.
  final pulumi.Input<String?>? diskBlobName,

  /// The size of the disk in Gibibytes.
  final pulumi.Input<int?>? diskSizeGiB,

  /// The storage type for the disk (i.e. Standard, Premium).
  final pulumi.Input<dynamic>? diskType,

  /// When backed by a blob, the URI of underlying blob.
  final pulumi.Input<String?>? diskUri,

  /// The host caching policy of the disk (i.e. None, ReadOnly, ReadWrite).
  final pulumi.Input<String?>? hostCaching,

  /// The name of the lab.
  required final pulumi.Input<String> labName,

  /// The resource ID of the VM to which this disk is leased.
  final pulumi.Input<String?>? leasedByLabVmId,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// When backed by managed disk, this is the ID of the compute disk resource.
  final pulumi.Input<String?>? managedDiskId,

  /// The name of the disk.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// When backed by a blob, the storage account where the blob is.
  final pulumi.Input<String?>? storageAccountId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the user profile.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskBlobName': ?diskBlobName,
      'diskSizeGiB': ?diskSizeGiB,
      'diskType': ?diskType,
      'diskUri': ?diskUri,
      'hostCaching': ?hostCaching,
      'labName': labName,
      'leasedByLabVmId': ?leasedByLabVmId,
      'location': ?location,
      'managedDiskId': ?managedDiskId,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'storageAccountId': ?storageAccountId,
      'tags': ?tags,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskBlobName: pulumi.decodeOptionalInput(
        map['diskBlobName'],
        pulumi.decodeString,
      ),
      diskSizeGiB: pulumi.decodeOptionalInput(
        map['diskSizeGiB'],
        pulumi.decodeInt,
      ),
      diskType: pulumi.decodeOptionalInput(map['diskType'], (value) => value),
      diskUri: pulumi.decodeOptionalInput(map['diskUri'], pulumi.decodeString),
      hostCaching: pulumi.decodeOptionalInput(
        map['hostCaching'],
        pulumi.decodeString,
      ),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      leasedByLabVmId: pulumi.decodeOptionalInput(
        map['leasedByLabVmId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedDiskId: pulumi.decodeOptionalInput(
        map['managedDiskId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
