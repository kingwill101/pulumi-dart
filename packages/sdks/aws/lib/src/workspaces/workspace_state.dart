// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_workspace_properties.dart';

/// Input properties used for looking up and filtering Workspace resources.
class const WorkspaceState({
  /// ID of the bundle for the WorkSpace.
  final pulumi.Input<String?>? bundleId,

  /// Name of the WorkSpace, as seen by the operating system.
  final pulumi.Input<String?>? computerName,

  /// ID of the directory for the WorkSpace.
  final pulumi.Input<String?>? directoryId,

  /// IP address of the WorkSpace.
  final pulumi.Input<String?>? ipAddress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether the data stored on the root volume is encrypted.
  final pulumi.Input<bool?>? rootVolumeEncryptionEnabled,

  /// Operational state of the WorkSpace.
  final pulumi.Input<String?>? state,

  /// Tags for the WorkSpace. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// User name of the user for the WorkSpace. This user name must exist in the directory for the WorkSpace.
  final pulumi.Input<String?>? userName,

  /// Whether the data stored on the user volume is encrypted.
  final pulumi.Input<bool?>? userVolumeEncryptionEnabled,

  /// ARN of a symmetric AWS KMS customer master key (CMK) used to encrypt data stored on your WorkSpace. Amazon WorkSpaces does not support asymmetric CMKs.
  final pulumi.Input<String?>? volumeEncryptionKey,

  /// WorkSpace properties. Defined below.
  final pulumi.Input<WorkspaceWorkspaceProperties?>? workspaceProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleId': ?bundleId,
      'computerName': ?computerName,
      'directoryId': ?directoryId,
      'ipAddress': ?ipAddress,
      'region': ?region,
      'rootVolumeEncryptionEnabled': ?rootVolumeEncryptionEnabled,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userName': ?userName,
      'userVolumeEncryptionEnabled': ?userVolumeEncryptionEnabled,
      'volumeEncryptionKey': ?volumeEncryptionKey,
      'workspaceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceWorkspaceProperties,
            Map<String, dynamic>
          >(workspaceProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rootVolumeEncryptionEnabled: pulumi.decodeOptionalInput(
        map['rootVolumeEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
      userVolumeEncryptionEnabled: pulumi.decodeOptionalInput(
        map['userVolumeEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      volumeEncryptionKey: pulumi.decodeOptionalInput(
        map['volumeEncryptionKey'],
        pulumi.decodeString,
      ),
      workspaceProperties: pulumi.decodeOptionalObjectInput(
        map['workspaceProperties'],
        WorkspaceWorkspaceProperties.fromMap,
      ),
    );
  }
}
