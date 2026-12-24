// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_frontdoor_get_experiment_args_doc}
/// Arguments for getExperiment.
/// {@endtemplate}
/// {@macro pulumi_frontdoor_get_experiment_args_doc}
class const GetExperimentArgs({
  /// The Experiment identifier associated with the Experiment
  required final pulumi.Input<String> experimentName,

  /// The Profile identifier associated with the Tenant and Partner
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'experimentName': experimentName,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      experimentName: pulumi.decodeInput(
        map['experimentName'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
