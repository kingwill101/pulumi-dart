// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chaos_get_experiment_execution_details_args_doc}
/// Arguments for getExperimentExecutionDetails.
/// {@endtemplate}
/// {@macro pulumi_chaos_get_experiment_execution_details_args_doc}
class const GetExperimentExecutionDetailsArgs({
  /// GUID that represents a Experiment execution detail.
  required final pulumi.Input<String> executionId,

  /// String that represents a Experiment resource name.
  required final pulumi.Input<String> experimentName,

  /// String that represents an Azure resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionId': executionId,
      'experimentName': experimentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionId: pulumi.decodeInput(map['executionId'], pulumi.decodeString),
      experimentName: pulumi.decodeInput(
        map['experimentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
