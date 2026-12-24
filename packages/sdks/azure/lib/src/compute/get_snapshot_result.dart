// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_snapshot_encryption_setting.dart';

/// Result data returned by getSnapshot.
class const GetSnapshotResult({
  final String? creationOption,

  /// The size of the Snapshotted Disk in GB.
  final int? diskSizeGb,
  final List<GetSnapshotEncryptionSetting>? encryptionSettings,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? osType,
  final String? resourceGroupName,

  /// The reference to an existing snapshot.
  final String? sourceResourceId,

  /// The URI to a Managed or Unmanaged Disk.
  final String? sourceUri,

  /// The ID of an storage account.
  final String? storageAccountId,
  final String? timeCreated,

  /// Whether Trusted Launch is enabled for the Snapshot.
  final bool? trustedLaunchEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationOption': ?creationOption,
      'diskSizeGb': ?diskSizeGb,
      'encryptionSettings': ?switch (encryptionSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSnapshotEncryptionSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'osType': ?osType,
      'resourceGroupName': ?resourceGroupName,
      'sourceResourceId': ?sourceResourceId,
      'sourceUri': ?sourceUri,
      'storageAccountId': ?storageAccountId,
      'timeCreated': ?timeCreated,
      'trustedLaunchEnabled': ?trustedLaunchEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationOption: pulumi.decodeOptional(
        map['creationOption'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptional(map['diskSizeGb'], pulumi.decodeInt),
      encryptionSettings: pulumi.decodeOptional(
        map['encryptionSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSnapshotEncryptionSetting.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptional(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      sourceUri: pulumi.decodeOptional(map['sourceUri'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      trustedLaunchEnabled: pulumi.decodeOptional(
        map['trustedLaunchEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
