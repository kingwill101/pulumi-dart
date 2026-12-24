// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_volume_response.dart';

/// Contains information about the volumes that can be mounted by Containers in the Container Groups.
class const NGroupCGPropertyVolumeResponse({
  /// The Azure File volume.
  final pulumi.Input<AzureFileVolumeResponse?>? azureFile,

  /// The name of the volume.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureFileVolumeResponse,
            Map<String, dynamic>
          >(azureFile, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFile: pulumi.decodeOptionalObjectInput(
        map['azureFile'],
        AzureFileVolumeResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
