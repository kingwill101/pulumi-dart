// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_volume_response.dart';
import 'git_repo_volume_response.dart';

/// The properties of the volume.
class const VolumeResponse({
  /// The Azure File volume.
  final pulumi.Input<AzureFileVolumeResponse?>? azureFile,

  /// The empty directory volume.
  final pulumi.Input<dynamic>? emptyDir,

  /// The git repo volume.
  final pulumi.Input<GitRepoVolumeResponse?>? gitRepo,

  /// The name of the volume.
  required final pulumi.Input<String> name,

  /// The secret volume.
  final pulumi.Input<Map<String, String>?>? secret,

  /// The secret reference volume.
  final pulumi.Input<Map<String, String>?>? secretReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileVolumeResponse,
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
      'secretReference': ?secretReference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFile: pulumi.decodeOptionalObjectInput(
        map['azureFile'],
        AzureFileVolumeResponse.fromMap,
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
      secretReference: pulumi.decodeOptionalInput(
        map['secretReference'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
