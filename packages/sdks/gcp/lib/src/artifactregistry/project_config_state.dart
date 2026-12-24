// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_config_platform_logs_config.dart';

/// Input properties used for looking up and filtering ProjectConfig resources.
class const ProjectConfigState({
  /// The name of the location this config is located in.
  final pulumi.Input<String?>? location,

  /// The name of the project's config.
  /// Always of the form: projects/{project}/locations/{location}/projectConfig
  final pulumi.Input<String?>? name,

  /// Configuration for platform logs.
  /// Structure is documented below.
  final pulumi.Input<ProjectConfigPlatformLogsConfig?>? platformLogsConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'platformLogsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectConfigPlatformLogsConfig,
            Map<String, dynamic>
          >(platformLogsConfig, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      platformLogsConfig: pulumi.decodeOptionalObjectInput(
        map['platformLogsConfig'],
        ProjectConfigPlatformLogsConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
