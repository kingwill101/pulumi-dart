// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_script_execution_logs_args_doc}
/// Arguments for getScriptExecutionLogs.
/// {@endtemplate}
/// {@macro pulumi_avs_get_script_execution_logs_args_doc}
class const GetScriptExecutionLogsArgs({
  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the script cmdlet.
  required final pulumi.Input<String> scriptExecutionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'scriptExecutionName': scriptExecutionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scriptExecutionName: pulumi.decodeInput(
        map['scriptExecutionName'],
        pulumi.decodeString,
      ),
    );
  }
}
