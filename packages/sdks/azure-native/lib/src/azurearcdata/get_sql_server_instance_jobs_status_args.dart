// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_sql_server_instance_jobs_status_args_doc}
/// Arguments for getSqlServerInstanceJobsStatus.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_sql_server_instance_jobs_status_args_doc}
class const GetSqlServerInstanceJobsStatusArgs({
  /// The name of the feature to retrieve the job status for.
  final pulumi.Input<String?>? featureName,

  /// The type of the job to retrieve the status for.
  final pulumi.Input<String?>? jobType,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Server Instance
  required final pulumi.Input<String> sqlServerInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureName': ?featureName,
      'jobType': ?jobType,
      'resourceGroupName': resourceGroupName,
      'sqlServerInstanceName': sqlServerInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureName: pulumi.decodeOptionalInput(
        map['featureName'],
        pulumi.decodeString,
      ),
      jobType: pulumi.decodeOptionalInput(map['jobType'], pulumi.decodeString),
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
