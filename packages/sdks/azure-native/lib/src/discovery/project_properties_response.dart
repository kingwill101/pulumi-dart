// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_settings_response.dart';

/// Project properties
class const ProjectPropertiesResponse({
  /// Foundry project endpoint URI.
  required final pulumi.Input<String> foundryProjectEndpoint,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Settings for the project.
  final pulumi.Input<ProjectSettingsResponse?>? settings,

  /// Allowed StorageContainers (Control plane resource references).
  final pulumi.Input<List<String>?>? storageContainerIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'foundryProjectEndpoint': foundryProjectEndpoint,
      'provisioningState': provisioningState,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectSettingsResponse,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'storageContainerIds': ?storageContainerIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      foundryProjectEndpoint: pulumi.decodeInput(
        map['foundryProjectEndpoint'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        ProjectSettingsResponse.fromMap,
      ),
      storageContainerIds: pulumi.decodeOptionalInput(
        map['storageContainerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
