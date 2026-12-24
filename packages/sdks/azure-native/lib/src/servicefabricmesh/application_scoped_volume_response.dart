// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_scoped_volume_creation_parameters_service_fabric_volume_disk_response.dart';

/// Describes a volume whose lifetime is scoped to the application's lifetime.
class const ApplicationScopedVolumeResponse({
  /// Describes parameters for creating application-scoped volumes.
  required final pulumi.Input<
    ApplicationScopedVolumeCreationParametersServiceFabricVolumeDiskResponse
  >
  creationParameters,

  /// The path within the container at which the volume should be mounted. Only valid path characters are allowed.
  required final pulumi.Input<String> destinationPath,

  /// Name of the volume being referenced.
  required final pulumi.Input<String> name,

  /// The flag indicating whether the volume is read only. Default is 'false'.
  final pulumi.Input<bool?>? readOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationParameters':
          pulumi.Input.mapInputValue<
            ApplicationScopedVolumeCreationParametersServiceFabricVolumeDiskResponse,
            Map<String, dynamic>
          >(creationParameters, (value) => value.toMap()),
      'destinationPath': destinationPath,
      'name': name,
      'readOnly': ?readOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationParameters: pulumi.decodeObjectInput(
        map['creationParameters'],
        ApplicationScopedVolumeCreationParametersServiceFabricVolumeDiskResponse
            .fromMap,
      ),
      destinationPath: pulumi.decodeInput(
        map['destinationPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
    );
  }
}
