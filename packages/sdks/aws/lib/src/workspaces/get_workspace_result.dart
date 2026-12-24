// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workspace_workspace_property.dart';

/// Result data returned by getWorkspace.
class const GetWorkspaceResult({
  /// ID of the bundle for the WorkSpace.
  final String? bundleId,

  /// Name of the WorkSpace, as seen by the operating system.
  final String? computerName,
  final String? directoryId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// IP address of the WorkSpace.
  final String? ipAddress,
  final String? region,

  /// Whether the data stored on the root volume is encrypted.
  final bool? rootVolumeEncryptionEnabled,

  /// Operational state of the WorkSpace.
  final String? state,

  /// Tags for the WorkSpace.
  final Map<String, String>? tags,
  final String? userName,

  /// Whether the data stored on the user volume is encrypted.
  final bool? userVolumeEncryptionEnabled,

  /// Symmetric AWS KMS customer master key (CMK) used to encrypt data stored on your WorkSpace. Amazon WorkSpaces does not support asymmetric CMKs.
  final String? volumeEncryptionKey,
  final String? workspaceId,

  /// WorkSpace properties.
  final List<GetWorkspaceWorkspaceProperty>? workspaceProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleId': ?bundleId,
      'computerName': ?computerName,
      'directoryId': ?directoryId,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'region': ?region,
      'rootVolumeEncryptionEnabled': ?rootVolumeEncryptionEnabled,
      'state': ?state,
      'tags': ?tags,
      'userName': ?userName,
      'userVolumeEncryptionEnabled': ?userVolumeEncryptionEnabled,
      'volumeEncryptionKey': ?volumeEncryptionKey,
      'workspaceId': ?workspaceId,
      'workspaceProperties': ?switch (workspaceProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkspaceWorkspaceProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleId: pulumi.decodeOptional(map['bundleId'], pulumi.decodeString),
      computerName: pulumi.decodeOptional(
        map['computerName'],
        pulumi.decodeString,
      ),
      directoryId: pulumi.decodeOptional(
        map['directoryId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rootVolumeEncryptionEnabled: pulumi.decodeOptional(
        map['rootVolumeEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
      userVolumeEncryptionEnabled: pulumi.decodeOptional(
        map['userVolumeEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      volumeEncryptionKey: pulumi.decodeOptional(
        map['volumeEncryptionKey'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
      workspaceProperties: pulumi.decodeOptional(
        map['workspaceProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkspaceWorkspaceProperty.fromMap,
        ),
      ),
    );
  }
}
