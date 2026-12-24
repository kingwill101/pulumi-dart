// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_get_sql_sites_controller_args_doc}
/// Arguments for getSqlSitesController.
/// {@endtemplate}
/// {@macro pulumi_offazure_get_sql_sites_controller_args_doc}
class const GetSqlSitesControllerArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site name
  required final pulumi.Input<String> siteName,

  /// SQL site name.
  required final pulumi.Input<String> sqlSiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
      'sqlSiteName': sqlSiteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      sqlSiteName: pulumi.decodeInput(map['sqlSiteName'], pulumi.decodeString),
    );
  }
}
