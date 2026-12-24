// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_sql_server_esu_license_args_doc}
/// Arguments for getSqlServerEsuLicense.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_sql_server_esu_license_args_doc}
class const GetSqlServerEsuLicenseArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Server ESU License
  required final pulumi.Input<String> sqlServerEsuLicenseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sqlServerEsuLicenseName': sqlServerEsuLicenseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerEsuLicenseName: pulumi.decodeInput(
        map['sqlServerEsuLicenseName'],
        pulumi.decodeString,
      ),
    );
  }
}
