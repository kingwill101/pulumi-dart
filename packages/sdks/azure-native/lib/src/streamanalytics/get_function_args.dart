// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_get_function_args_doc}
/// Arguments for getFunction.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_get_function_args_doc}
class const GetFunctionArgs({
  /// The name of the function.
  required final pulumi.Input<String> functionName,

  /// The name of the streaming job.
  required final pulumi.Input<String> jobName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': functionName,
      'jobName': jobName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
