// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_volume_container_group_response.dart';
import 'git_repo_volume_response.dart';

/// The properties of the volume.
class const VolumeContainerGroupResponse({
  /// The Azure File volume.
  final pulumi.Input<AzureFileVolumeContainerGroupResponse?>? azureFile,

  /// The empty directory volume.
  final pulumi.Input<dynamic>? emptyDir,

  /// The git repo volume.
  final pulumi.Input<GitRepoVolumeResponse?>? gitRepo,

  /// The name of the volume.
  required final pulumi.Input<String> name,

  /// The secret volume.
  final pulumi.Input<Map<String, String>?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileVolumeContainerGroupResponse,
            Map<String, dynamic>
          >(azureFile, (value) => value.toMap()),
      'emptyDir': ?emptyDir,
      'gitRepo':
          ?pulumi.Input.mapOptionalInputValue<
            GitRepoVolumeResponse,
            Map<String, dynamic>
          >(gitRepo, (value) => value.toMap()),
      'name': name,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFile: pulumi.decodeOptionalObjectInput(
        map['azureFile'],
        AzureFileVolumeContainerGroupResponse.fromMap,
      ),
      emptyDir: pulumi.decodeOptionalInput(map['emptyDir'], (value) => value),
      gitRepo: pulumi.decodeOptionalObjectInput(
        map['gitRepo'],
        GitRepoVolumeResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(
        map['secret'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
