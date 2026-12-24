// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_get_output_args_doc}
/// Arguments for getOutput.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_get_output_args_doc}
class const GetOutputArgs({
  /// The name of the streaming job.
  required final pulumi.Input<String> jobName,

  /// The name of the output.
  required final pulumi.Input<String> outputName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobName': jobName,
      'outputName': outputName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      outputName: pulumi.decodeInput(map['outputName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
