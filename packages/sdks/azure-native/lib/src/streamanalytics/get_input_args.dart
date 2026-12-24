// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_get_input_args_doc}
/// Arguments for getInput.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_get_input_args_doc}
class const GetInputArgs({
  /// The name of the input.
  required final pulumi.Input<String> inputName,

  /// The name of the streaming job.
  required final pulumi.Input<String> jobName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputName': inputName,
      'jobName': jobName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputName: pulumi.decodeInput(map['inputName'], pulumi.decodeString),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
