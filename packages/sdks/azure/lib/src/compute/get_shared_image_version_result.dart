// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_shared_image_version_target_region.dart';

/// Result data returned by getSharedImageVersion.
class const GetSharedImageVersionResult({
  /// Is this Image Version excluded from the `latest` filter?
  final bool? excludeFromLatest,
  final String? galleryName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? imageName,

  /// The supported Azure location where the Shared Image Gallery exists.
  final String? location,

  /// The ID of the Managed Image which was the source of this Shared Image Version.
  final String? managedImageId,

  /// The Azure Region in which this Image Version exists.
  final String? name,

  /// The size of the OS disk snapshot (in Gigabytes) which was the source of this Shared Image Version.
  final int? osDiskImageSizeGb,

  /// The ID of the OS disk snapshot which was the source of this Shared Image Version.
  final String? osDiskSnapshotId,
  final String? resourceGroupName,
  final bool? sortVersionsBySemver,

  /// A mapping of tags assigned to the Shared Image.
  final Map<String, String>? tags,

  /// One or more `targetRegion` blocks as documented below.
  final List<GetSharedImageVersionTargetRegion>? targetRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeFromLatest': ?excludeFromLatest,
      'galleryName': ?galleryName,
      'id': ?id,
      'imageName': ?imageName,
      'location': ?location,
      'managedImageId': ?managedImageId,
      'name': ?name,
      'osDiskImageSizeGb': ?osDiskImageSizeGb,
      'osDiskSnapshotId': ?osDiskSnapshotId,
      'resourceGroupName': ?resourceGroupName,
      'sortVersionsBySemver': ?sortVersionsBySemver,
      'tags': ?tags,
      'targetRegions': ?switch (targetRegions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSharedImageVersionTargetRegion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeFromLatest: pulumi.decodeOptional(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      galleryName: pulumi.decodeOptional(
        map['galleryName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageName: pulumi.decodeOptional(map['imageName'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedImageId: pulumi.decodeOptional(
        map['managedImageId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osDiskImageSizeGb: pulumi.decodeOptional(
        map['osDiskImageSizeGb'],
        pulumi.decodeInt,
      ),
      osDiskSnapshotId: pulumi.decodeOptional(
        map['osDiskSnapshotId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sortVersionsBySemver: pulumi.decodeOptional(
        map['sortVersionsBySemver'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRegions: pulumi.decodeOptional(
        map['targetRegions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSharedImageVersionTargetRegion.fromMap,
        ),
      ),
    );
  }
}
