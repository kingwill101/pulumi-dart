// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_web_app_discovery_site_data_sources_controller_args_doc}
/// The set of arguments for WebAppDiscoverySiteDataSourcesController.
/// {@endtemplate}
/// {@macro pulumi_offazure_web_app_discovery_site_data_sources_controller_args_doc}
class const WebAppDiscoverySiteDataSourcesControllerArgs({
  /// Data Source ARM name.
  final pulumi.Input<String?>? discoverySiteDataSourceName,

  /// Gets or sets the discovery site Id.
  final pulumi.Input<String?>? discoverySiteId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site name
  required final pulumi.Input<String> siteName,

  /// Web app site name.
  required final pulumi.Input<String> webAppSiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoverySiteDataSourceName': ?discoverySiteDataSourceName,
      'discoverySiteId': ?discoverySiteId,
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
      'webAppSiteName': webAppSiteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoverySiteDataSourceName: pulumi.decodeOptionalInput(
        map['discoverySiteDataSourceName'],
        pulumi.decodeString,
      ),
      discoverySiteId: pulumi.decodeOptionalInput(
        map['discoverySiteId'],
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
