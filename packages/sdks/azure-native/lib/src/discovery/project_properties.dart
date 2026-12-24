// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_settings.dart';

/// Project properties
class const ProjectProperties({
  /// Settings for the project.
  final pulumi.Input<ProjectSettings?>? settings,

  /// Allowed StorageContainers (Control plane resource references).
  final pulumi.Input<List<String>?>? storageContainerIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'storageContainerIds': ?storageContainerIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        ProjectSettings.fromMap,
      ),
      storageContainerIds: pulumi.decodeOptionalInput(
        map['storageContainerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
