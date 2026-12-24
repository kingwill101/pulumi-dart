// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binding.dart';
import 'directory_path.dart';
import 'resource_requirements.dart';
import 'web_application_configuration.dart';
import 'web_application_directory.dart';
import 'web_application_framework.dart';

/// ApacheTomcat web application.
class const ApacheTomcatWebApplication({
  /// Gets or sets the web application id.
  final pulumi.Input<String?>? applicationId,

  /// Gets or sets the web application name.
  final pulumi.Input<String?>? applicationName,

  /// Gets or sets application scratch path.
  final pulumi.Input<String?>? applicationScratchPath,

  /// Gets or sets the bindings for the application.
  final pulumi.Input<List<Binding>?>? bindings,

  /// Gets or sets application configuration.
  final pulumi.Input<List<WebApplicationConfiguration>?>? configurations,

  /// Gets or sets application directories.
  final pulumi.Input<List<WebApplicationDirectory>?>? directories,

  /// Gets or sets the discovered frameworks of application.
  final pulumi.Input<List<WebApplicationFramework>?>? discoveredFrameworks,

  /// Gets or sets the display name.
  final pulumi.Input<String?>? displayName,

  /// Resource Requirements.
  final pulumi.Input<ResourceRequirements?>? limits,

  /// Second level entity for virtual directories.
  final pulumi.Input<DirectoryPath?>? path,

  /// Framework specific data for a web application.
  final pulumi.Input<WebApplicationFramework?>? primaryFramework,

  /// Resource Requirements.
  final pulumi.Input<ResourceRequirements?>? requests,

  /// Gets or sets the web server id.
  final pulumi.Input<String?>? webServerId,

  /// Gets or sets the web server name.
  final pulumi.Input<String?>? webServerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'applicationName': ?applicationName,
      'applicationScratchPath': ?applicationScratchPath,
      'bindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<Binding>,
            List<Map<String, dynamic>>
          >(
            bindings,
            (value) => pulumi.Input.encodeList<Binding, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationConfiguration>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'directories':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationDirectory>,
            List<Map<String, dynamic>>
          >(
            directories,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationDirectory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discoveredFrameworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationFramework>,
            List<Map<String, dynamic>>
          >(
            discoveredFrameworks,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationFramework,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayName': ?displayName,
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirements,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryPath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
      'primaryFramework':
          ?pulumi.Input.mapOptionalInputValue<
            WebApplicationFramework,
            Map<String, dynamic>
          >(primaryFramework, (value) => value.toMap()),
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirements,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
      'webServerId': ?webServerId,
      'webServerName': ?webServerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      applicationScratchPath: pulumi.decodeOptionalInput(
        map['applicationScratchPath'],
        pulumi.decodeString,
      ),
      bindings: pulumi.decodeOptionalInput(
        map['bindings'],
        (value) => pulumi.decodeObjectList(value, Binding.fromMap),
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) =>
            pulumi.decodeObjectList(value, WebApplicationConfiguration.fromMap),
      ),
      directories: pulumi.decodeOptionalInput(
        map['directories'],
        (value) =>
            pulumi.decodeObjectList(value, WebApplicationDirectory.fromMap),
      ),
      discoveredFrameworks: pulumi.decodeOptionalInput(
        map['discoveredFrameworks'],
        (value) =>
            pulumi.decodeObjectList(value, WebApplicationFramework.fromMap),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        ResourceRequirements.fromMap,
      ),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        DirectoryPath.fromMap,
      ),
      primaryFramework: pulumi.decodeOptionalObjectInput(
        map['primaryFramework'],
        WebApplicationFramework.fromMap,
      ),
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        ResourceRequirements.fromMap,
      ),
      webServerId: pulumi.decodeOptionalInput(
        map['webServerId'],
        pulumi.decodeString,
      ),
      webServerName: pulumi.decodeOptionalInput(
        map['webServerName'],
        pulumi.decodeString,
      ),
    );
  }
}
