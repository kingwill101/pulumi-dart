// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_sql_server_license_args_doc}
/// Arguments for getSqlServerLicense.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_sql_server_license_args_doc}
class const GetSqlServerLicenseArgs({
  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Server License
  required final pulumi.Input<String> sqlServerLicenseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sqlServerLicenseName': sqlServerLicenseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerLicenseName: pulumi.decodeInput(
        map['sqlServerLicenseName'],
        pulumi.decodeString,
      ),
    );
  }
}
