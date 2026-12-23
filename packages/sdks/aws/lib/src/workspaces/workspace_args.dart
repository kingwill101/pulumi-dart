// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'workspace_workspace_properties.dart';

/// {@template pulumi_workspaces_workspace_workspace_args_doc}
/// The set of arguments for Workspace.
/// {@endtemplate}
/// {@macro pulumi_workspaces_workspace_workspace_args_doc}
class WorkspaceArgs {
  /// ID of the bundle for the WorkSpace.
  final pulumi.Input<String> bundleId;
  /// ID of the directory for the WorkSpace.
  final pulumi.Input<String> directoryId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Whether the data stored on the root volume is encrypted.
  final pulumi.Input<bool?>? rootVolumeEncryptionEnabled;
  /// Tags for the WorkSpace. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  /// User name of the user for the WorkSpace. This user name must exist in the directory for the WorkSpace.
  final pulumi.Input<String> userName;
  /// Whether the data stored on the user volume is encrypted.
  final pulumi.Input<bool?>? userVolumeEncryptionEnabled;
  /// ARN of a symmetric AWS KMS customer master key (CMK) used to encrypt data stored on your WorkSpace. Amazon WorkSpaces does not support asymmetric CMKs.
  final pulumi.Input<String?>? volumeEncryptionKey;
  /// WorkSpace properties. Defined below.
  final pulumi.Input<WorkspaceWorkspaceProperties?>? workspaceProperties;

  /// Creates a new [WorkspaceArgs].
  /// [bundleId] ID of the bundle for the WorkSpace.
  /// [directoryId] ID of the directory for the WorkSpace.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [rootVolumeEncryptionEnabled] Whether the data stored on the root volume is encrypted.
  /// [tags] Tags for the WorkSpace. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [userName] User name of the user for the WorkSpace. This user name must exist in the directory for the WorkSpace.
  /// [userVolumeEncryptionEnabled] Whether the data stored on the user volume is encrypted.
  /// [volumeEncryptionKey] ARN of a symmetric AWS KMS customer master key (CMK) used to encrypt data stored on your WorkSpace. Amazon WorkSpaces does not support asymmetric CMKs.
  /// [workspaceProperties] WorkSpace properties. Defined below.
  const WorkspaceArgs({
    required this.bundleId,
    required this.directoryId,
    this.region,
    this.rootVolumeEncryptionEnabled,
    this.tags,
    required this.userName,
    this.userVolumeEncryptionEnabled,
    this.volumeEncryptionKey,
    this.workspaceProperties,
  });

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
      'workspaceProperties': ?pulumi.Input.mapOptionalInputValue<WorkspaceWorkspaceProperties, Map<String, dynamic>>(workspaceProperties, (value) => value.toMap()),
    };
  }

  factory WorkspaceArgs.fromMap(Map<String, dynamic> map) {
    return WorkspaceArgs(
      bundleId: pulumi.Input.fromValue(map['bundleId'] as String),
      directoryId: pulumi.Input.fromValue(map['directoryId'] as String),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      rootVolumeEncryptionEnabled: (() { final guardedValue = map['rootVolumeEncryptionEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      userName: pulumi.Input.fromValue(map['userName'] as String),
      userVolumeEncryptionEnabled: (() { final guardedValue = map['userVolumeEncryptionEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      volumeEncryptionKey: (() { final guardedValue = map['volumeEncryptionKey']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      workspaceProperties: (() { final guardedValue = map['workspaceProperties']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WorkspaceWorkspaceProperties.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
