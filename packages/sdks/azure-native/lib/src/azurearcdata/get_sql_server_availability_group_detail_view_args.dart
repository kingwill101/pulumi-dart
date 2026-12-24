// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_sql_server_availability_group_detail_view_args_doc}
/// Arguments for getSqlServerAvailabilityGroupDetailView.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_sql_server_availability_group_detail_view_args_doc}
class const GetSqlServerAvailabilityGroupDetailViewArgs({
  /// Name of SQL Availability Group
  required final pulumi.Input<String> availabilityGroupName,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Server Instance
  required final pulumi.Input<String> sqlServerInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityGroupName': availabilityGroupName,
      'resourceGroupName': resourceGroupName,
      'sqlServerInstanceName': sqlServerInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityGroupName: pulumi.decodeInput(
        map['availabilityGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerInstanceName: pulumi.decodeInput(
        map['sqlServerInstanceName'],
        pulumi.decodeString,
      ),
    );
  }
}
