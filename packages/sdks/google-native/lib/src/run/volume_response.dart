// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_map_volume_source_response.dart';
import 'empty_dir_volume_source_response.dart';
import 'secret_volume_source_response.dart';

/// Volume represents a named volume in a container.
class const VolumeResponse({
  /// Not supported in Cloud Run.
  required final pulumi.Input<ConfigMapVolumeSourceResponse> configMap,

  /// Ephemeral storage used as a shared volume.
  required final pulumi.Input<EmptyDirVolumeSourceResponse> emptyDir,

  /// Volume's name. In Cloud Run Fully Managed, the name 'cloudsql' is reserved.
  required final pulumi.Input<String> name,

  /// The secret's value will be presented as the content of a file whose name is defined in the item path. If no items are defined, the name of the file is the secretName.
  required final pulumi.Input<SecretVolumeSourceResponse> secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configMap':
          pulumi.Input.mapInputValue<
            ConfigMapVolumeSourceResponse,
            Map<String, dynamic>
          >(configMap, (value) => value.toMap()),
      'emptyDir':
          pulumi.Input.mapInputValue<
            EmptyDirVolumeSourceResponse,
            Map<String, dynamic>
          >(emptyDir, (value) => value.toMap()),
      'name': name,
      'secret':
          pulumi.Input.mapInputValue<
            SecretVolumeSourceResponse,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMap: pulumi.decodeObjectInput(
        map['configMap'],
        ConfigMapVolumeSourceResponse.fromMap,
      ),
      emptyDir: pulumi.decodeObjectInput(
        map['emptyDir'],
        EmptyDirVolumeSourceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeObjectInput(
        map['secret'],
        SecretVolumeSourceResponse.fromMap,
      ),
    );
  }
}
