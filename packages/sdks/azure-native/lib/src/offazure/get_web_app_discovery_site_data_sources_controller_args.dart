// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_get_web_app_discovery_site_data_sources_controller_args_doc}
/// Arguments for getWebAppDiscoverySiteDataSourcesController.
/// {@endtemplate}
/// {@macro pulumi_offazure_get_web_app_discovery_site_data_sources_controller_args_doc}
class const GetWebAppDiscoverySiteDataSourcesControllerArgs({
  /// Data Source ARM name.
  required final pulumi.Input<String> discoverySiteDataSourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site name
  required final pulumi.Input<String> siteName,

  /// Web app site name.
  required final pulumi.Input<String> webAppSiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoverySiteDataSourceName': discoverySiteDataSourceName,
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
      'webAppSiteName': webAppSiteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoverySiteDataSourceName: pulumi.decodeInput(
        map['discoverySiteDataSourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      webAppSiteName: pulumi.decodeInput(
        map['webAppSiteName'],
        pulumi.decodeString,
      ),
    );
  }
}
