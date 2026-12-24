// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binding_response.dart';
import 'directory_path_response.dart';
import 'iisapplication_details_response.dart';
import 'iisvirtual_application_details_response.dart';
import 'iisweb_server_response.dart';
import 'resource_requirements_response.dart';
import 'web_application_configuration_response.dart';
import 'web_application_directory_response.dart';
import 'web_application_framework_response.dart';

/// IISWeb application.
class const IISWebApplicationResponse({
  /// Gets or sets the web application id.
  final pulumi.Input<String?>? applicationId,

  /// Gets or sets the web application name.
  final pulumi.Input<String?>? applicationName,

  /// Gets or sets application scratch path.
  final pulumi.Input<String?>? applicationScratchPath,

  /// Gets or sets the list of applications for the IIS web site.
  final pulumi.Input<List<IISApplicationDetailsResponse>?>? applications,

  /// Gets or sets the bindings for the application.
  final pulumi.Input<List<BindingResponse>?>? bindings,

  /// Gets or sets application configuration.
  final pulumi.Input<List<WebApplicationConfigurationResponse>?>?
  configurations,

  /// Gets or sets application directories.
  final pulumi.Input<List<WebApplicationDirectoryResponse>?>? directories,

  /// Gets or sets the discovered frameworks of application.
  final pulumi.Input<List<WebApplicationFrameworkResponse>?>?
  discoveredFrameworks,

  /// Gets or sets the display name.
  final pulumi.Input<String?>? displayName,

  /// IISWeb server.
  final pulumi.Input<IISWebServerResponse?>? iisWebServer,

  /// Resource Requirements.
  final pulumi.Input<ResourceRequirementsResponse?>? limits,

  /// Second level entity for virtual directories.
  final pulumi.Input<DirectoryPathResponse?>? path,

  /// Framework specific data for a web application.
  final pulumi.Input<WebApplicationFrameworkResponse?>? primaryFramework,

  /// Resource Requirements.
  final pulumi.Input<ResourceRequirementsResponse?>? requests,

  /// Gets or sets the list of application units for the web site.
  final pulumi.Input<List<IISVirtualApplicationDetailsResponse>?>?
  virtualApplications,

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
      'applications':
          ?pulumi.Input.mapOptionalInputValue<
            List<IISApplicationDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            applications,
            (value) =>
                pulumi.Input.encodeList<
                  IISApplicationDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<BindingResponse>,
            List<Map<String, dynamic>>
          >(
            bindings,
            (value) =>
                pulumi.Input.encodeList<BindingResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'directories':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationDirectoryResponse>,
            List<Map<String, dynamic>>
          >(
            directories,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationDirectoryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discoveredFrameworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationFrameworkResponse>,
            List<Map<String, dynamic>>
          >(
            discoveredFrameworks,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationFrameworkResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayName': ?displayName,
      'iisWebServer':
          ?pulumi.Input.mapOptionalInputValue<
            IISWebServerResponse,
            Map<String, dynamic>
          >(iisWebServer, (value) => value.toMap()),
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirementsResponse,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryPathResponse,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
      'primaryFramework':
          ?pulumi.Input.mapOptionalInputValue<
            WebApplicationFrameworkResponse,
            Map<String, dynamic>
          >(primaryFramework, (value) => value.toMap()),
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirementsResponse,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
      'virtualApplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<IISVirtualApplicationDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            virtualApplications,
            (value) =>
                pulumi.Input.encodeList<
                  IISVirtualApplicationDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      applications: pulumi.decodeOptionalInput(
        map['applications'],
        (value) => pulumi.decodeObjectList(
          value,
          IISApplicationDetailsResponse.fromMap,
        ),
      ),
      bindings: pulumi.decodeOptionalInput(
        map['bindings'],
        (value) => pulumi.decodeObjectList(value, BindingResponse.fromMap),
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          WebApplicationConfigurationResponse.fromMap,
        ),
      ),
      directories: pulumi.decodeOptionalInput(
        map['directories'],
        (value) => pulumi.decodeObjectList(
          value,
          WebApplicationDirectoryResponse.fromMap,
        ),
      ),
      discoveredFrameworks: pulumi.decodeOptionalInput(
        map['discoveredFrameworks'],
        (value) => pulumi.decodeObjectList(
          value,
          WebApplicationFrameworkResponse.fromMap,
        ),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      iisWebServer: pulumi.decodeOptionalObjectInput(
        map['iisWebServer'],
        IISWebServerResponse.fromMap,
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        ResourceRequirementsResponse.fromMap,
      ),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        DirectoryPathResponse.fromMap,
      ),
      primaryFramework: pulumi.decodeOptionalObjectInput(
        map['primaryFramework'],
        WebApplicationFrameworkResponse.fromMap,
      ),
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        ResourceRequirementsResponse.fromMap,
      ),
      virtualApplications: pulumi.decodeOptionalInput(
        map['virtualApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          IISVirtualApplicationDetailsResponse.fromMap,
        ),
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
