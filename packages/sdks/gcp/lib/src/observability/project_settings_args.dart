// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_observability_project_settings_project_settings_args_doc}
/// The set of arguments for ProjectSettings.
/// {@endtemplate}
/// {@macro pulumi_observability_project_settings_project_settings_args_doc}
class const ProjectSettingsArgs({
  /// The default storage location for new resources, e.g. buckets. Only valid for global location.
  final pulumi.Input<String?>? defaultStorageLocation,

  /// The default Cloud KMS key to use for new resources. Only valid for regional locations.
  final pulumi.Input<String?>? kmsKeyName,

  /// The location of the settings.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultStorageLocation': ?defaultStorageLocation,
      'kmsKeyName': ?kmsKeyName,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultStorageLocation: pulumi.decodeOptionalInput(
        map['defaultStorageLocation'],
        pulumi.decodeString,
      ),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
