// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_encryption_settings.dart';

/// Input properties used for looking up and filtering Snapshot resources.
class const SnapshotState({
  /// Indicates how the snapshot is to be created. Possible values are `Copy` or `Import`.
  ///
  /// &gt; **Note:** One of `sourceUri`, `sourceResourceId` or `storageAccountId` must be specified.
  final pulumi.Input<String?>? createOption,

  /// Specifies the ID of the Disk Access which should be used for this Snapshot. This is used in conjunction with setting `networkAccessPolicy` to `AllowPrivate`.
  final pulumi.Input<String?>? diskAccessId,

  /// The size of the Snapshotted Disk in GB.
  final pulumi.Input<int?>? diskSizeGb,

  /// A `encryptionSettings` block as defined below.
  ///
  /// &gt; **Note:** Removing `encryptionSettings` forces a new resource to be created.
  final pulumi.Input<SnapshotEncryptionSettings?>? encryptionSettings,

  /// Specifies if the Snapshot is incremental. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? incrementalEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Snapshot resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Policy for accessing the disk via network. Possible values are `AllowAll`, `AllowPrivate`, or `DenyAll`. Defaults to `AllowAll`.
  final pulumi.Input<String?>? networkAccessPolicy,

  /// Policy for controlling export on the disk. Possible values are `true` or `false`. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the resource group in which to create the Snapshot. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Specifies a reference to an existing snapshot, when `createOption` is `Copy`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceResourceId,

  /// Specifies the URI to a Managed or Unmanaged Disk. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceUri,

  /// Specifies the ID of an storage account. Used with `sourceUri` to allow authorization during import of unmanaged blobs from a different subscription. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountId,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether Trusted Launch is enabled for the Snapshot.
  final pulumi.Input<bool?>? trustedLaunchEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createOption': ?createOption,
      'diskAccessId': ?diskAccessId,
      'diskSizeGb': ?diskSizeGb,
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotEncryptionSettings,
            Map<String, dynamic>
          >(encryptionSettings, (value) => value.toMap()),
      'incrementalEnabled': ?incrementalEnabled,
      'location': ?location,
      'name': ?name,
      'networkAccessPolicy': ?networkAccessPolicy,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': ?resourceGroupName,
      'sourceResourceId': ?sourceResourceId,
      'sourceUri': ?sourceUri,
      'storageAccountId': ?storageAccountId,
      'tags': ?tags,
      'trustedLaunchEnabled': ?trustedLaunchEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createOption: pulumi.decodeOptionalInput(
        map['createOption'],
        pulumi.decodeString,
      ),
      diskAccessId: pulumi.decodeOptionalInput(
        map['diskAccessId'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      encryptionSettings: pulumi.decodeOptionalObjectInput(
        map['encryptionSettings'],
        SnapshotEncryptionSettings.fromMap,
      ),
      incrementalEnabled: pulumi.decodeOptionalInput(
        map['incrementalEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkAccessPolicy: pulumi.decodeOptionalInput(
        map['networkAccessPolicy'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      sourceUri: pulumi.decodeOptionalInput(
        map['sourceUri'],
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
      trustedLaunchEnabled: pulumi.decodeOptionalInput(
        map['trustedLaunchEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
