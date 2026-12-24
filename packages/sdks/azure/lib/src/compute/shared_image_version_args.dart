// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shared_image_version_target_region.dart';

/// {@template pulumi_compute_shared_image_version_shared_image_version_args_doc}
/// The set of arguments for SharedImageVersion.
/// {@endtemplate}
/// {@macro pulumi_compute_shared_image_version_shared_image_version_args_doc}
class const SharedImageVersionArgs({
  /// URI of the Azure Storage Blob used to create the Image Version. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** You must specify exact one of `blobUri`, `managedImageId` and `osDiskSnapshotId`.
  ///
  /// &gt; **NOTE:** `blobUri` and `storageAccountId` must be specified together
  final pulumi.Input<String?>? blobUri,

  /// Specifies whether this Shared Image Version can be deleted from the Azure Regions this is replicated to. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? deletionOfReplicatedLocationsEnabled,

  /// The end of life date in RFC3339 format of the Image Version.
  final pulumi.Input<String?>? endOfLifeDate,

  /// Should this Image Version be excluded from the `latest` filter? If set to `true` this Image Version won't be returned for the `latest` version. Defaults to `false`.
  final pulumi.Input<bool?>? excludeFromLatest,

  /// The name of the Shared Image Gallery in which the Shared Image exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> galleryName,

  /// The name of the Shared Image within the Shared Image Gallery in which this Version should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> imageName,

  /// The Azure Region in which the Shared Image Gallery exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The ID of the Managed Image or Virtual Machine ID which should be used for this Shared Image Version. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** The ID can be sourced from the `azure.compute.Image` data source or resource
  ///
  /// &gt; **NOTE:** You must specify exact one of `blobUri`, `managedImageId` and `osDiskSnapshotId`.
  final pulumi.Input<String?>? managedImageId,

  /// The version number for this Image Version, such as `1.0.0`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the OS disk snapshot which should be used for this Shared Image Version. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** You must specify exact one of `blobUri`, `managedImageId` and `osDiskSnapshotId`.
  final pulumi.Input<String?>? osDiskSnapshotId,

  /// Mode to be used for replication. Possible values are `Full` and `Shallow`. Defaults to `Full`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? replicationMode,

  /// The name of the Resource Group in which the Shared Image Gallery exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Storage Account where the Blob exists. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** `blobUri` and `storageAccountId` must be specified together
  final pulumi.Input<String?>? storageAccountId,

  /// A collection of tags which should be applied to this resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// One or more `targetRegion` blocks as documented below.
  required final pulumi.Input<List<SharedImageVersionTargetRegion>>
  targetRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobUri': ?blobUri,
      'deletionOfReplicatedLocationsEnabled':
          ?deletionOfReplicatedLocationsEnabled,
      'endOfLifeDate': ?endOfLifeDate,
      'excludeFromLatest': ?excludeFromLatest,
      'galleryName': galleryName,
      'imageName': imageName,
      'location': ?location,
      'managedImageId': ?managedImageId,
      'name': ?name,
      'osDiskSnapshotId': ?osDiskSnapshotId,
      'replicationMode': ?replicationMode,
      'resourceGroupName': resourceGroupName,
      'storageAccountId': ?storageAccountId,
      'tags': ?tags,
      'targetRegions':
          pulumi.Input.mapInputValue<
            List<SharedImageVersionTargetRegion>,
            List<Map<String, dynamic>>
          >(
            targetRegions,
            (value) =>
                pulumi.Input.encodeList<
                  SharedImageVersionTargetRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobUri: pulumi.decodeOptionalInput(map['blobUri'], pulumi.decodeString),
      deletionOfReplicatedLocationsEnabled: pulumi.decodeOptionalInput(
        map['deletionOfReplicatedLocationsEnabled'],
        pulumi.decodeBool,
      ),
      endOfLifeDate: pulumi.decodeOptionalInput(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      excludeFromLatest: pulumi.decodeOptionalInput(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedImageId: pulumi.decodeOptionalInput(
        map['managedImageId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osDiskSnapshotId: pulumi.decodeOptionalInput(
        map['osDiskSnapshotId'],
        pulumi.decodeString,
      ),
      replicationMode: pulumi.decodeOptionalInput(
        map['replicationMode'],
        pulumi.decodeString,
      ),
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
      targetRegions: pulumi.decodeInput(
        map['targetRegions'],
        (value) => pulumi.decodeObjectList(
          value,
          SharedImageVersionTargetRegion.fromMap,
        ),
      ),
    );
  }
}
