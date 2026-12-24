// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_business_case_operation_report_download_url_args_doc}
/// Arguments for getBusinessCaseOperationReportDownloadUrl.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_business_case_operation_report_download_url_args_doc}
class const GetBusinessCaseOperationReportDownloadUrlArgs({
  /// Business case ARM name
  required final pulumi.Input<String> businessCaseName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessCaseName': businessCaseName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessCaseName: pulumi.decodeInput(
        map['businessCaseName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
