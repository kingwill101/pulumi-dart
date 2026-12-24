// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_get_report_by_resource_group_name_args_doc}
/// Arguments for getReportByResourceGroupName.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_get_report_by_resource_group_name_args_doc}
class const GetReportByResourceGroupNameArgs({
  /// Report Name.
  required final pulumi.Input<String> reportName,

  /// Azure Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reportName': reportName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
