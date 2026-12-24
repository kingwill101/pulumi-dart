// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_workspace_properties.dart';

/// {@template pulumi_workspaces_workspace_workspace_args_doc}
/// The set of arguments for Workspace.
/// {@endtemplate}
/// {@macro pulumi_workspaces_workspace_workspace_args_doc}
class const WorkspaceArgs({
  /// ID of the bundle for the WorkSpace.
  required final pulumi.Input<String> bundleId,

  /// ID of the directory for the WorkSpace.
  required final pulumi.Input<String> directoryId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether the data stored on the root volume is encrypted.
  final pulumi.Input<bool?>? rootVolumeEncryptionEnabled,

  /// Tags for the WorkSpace. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// User name of the user for the WorkSpace. This user name must exist in the directory for the WorkSpace.
  required final pulumi.Input<String> userName,

  /// Whether the data stored on the user volume is encrypted.
  final pulumi.Input<bool?>? userVolumeEncryptionEnabled,

  /// ARN of a symmetric AWS KMS customer master key (CMK) used to encrypt data stored on your WorkSpace. Amazon WorkSpaces does not support asymmetric CMKs.
  final pulumi.Input<String?>? volumeEncryptionKey,

  /// WorkSpace properties. Defined below.
  final pulumi.Input<WorkspaceWorkspaceProperties?>? workspaceProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleId': bundleId,
      'directoryId': directoryId,
      'region': ?region,
      'rootVolumeEncryptionEnabled': ?rootVolumeEncryptionEnabled,
      'tags': ?tags,
      'userName': userName,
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
      bundleId: pulumi.decodeInput(map['bundleId'], pulumi.decodeString),
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rootVolumeEncryptionEnabled: pulumi.decodeOptionalInput(
        map['rootVolumeEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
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
