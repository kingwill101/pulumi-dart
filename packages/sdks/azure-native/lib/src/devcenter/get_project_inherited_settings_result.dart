// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_center_project_catalog_settings_response.dart';
import 'project_network_settings_response.dart';

/// Result data returned by getProjectInheritedSettings.
class const GetProjectInheritedSettingsResult({
  /// Network settings that will be enforced on this project.
  final ProjectNetworkSettingsResponse? networkSettings,

  /// Dev Center settings to be used when associating a project with a catalog.
  final DevCenterProjectCatalogSettingsResponse? projectCatalogSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkSettings': ?networkSettings?.toMap(),
      'projectCatalogSettings': ?projectCatalogSettings?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkSettings: pulumi.decodeNullableObject(
        map['networkSettings'],
        ProjectNetworkSettingsResponse.fromMap,
      ),
      projectCatalogSettings: pulumi.decodeNullableObject(
        map['projectCatalogSettings'],
        DevCenterProjectCatalogSettingsResponse.fromMap,
      ),
    );
  }
}
