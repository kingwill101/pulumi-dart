// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_get_sql_discovery_site_data_source_controller_args_doc}
/// Arguments for getSqlDiscoverySiteDataSourceController.
/// {@endtemplate}
/// {@macro pulumi_offazure_get_sql_discovery_site_data_source_controller_args_doc}
class const GetSqlDiscoverySiteDataSourceControllerArgs({
  /// SQL Discovery site data source name.
  required final pulumi.Input<String> discoverySiteDataSourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site name
  required final pulumi.Input<String> siteName,

  /// SQL site name.
  required final pulumi.Input<String> sqlSiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoverySiteDataSourceName': discoverySiteDataSourceName,
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
      'sqlSiteName': sqlSiteName,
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
      sqlSiteName: pulumi.decodeInput(map['sqlSiteName'], pulumi.decodeString),
    );
  }
}
