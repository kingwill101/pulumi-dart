// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_instance_args_doc}
/// Arguments for getInstance.
/// {@endtemplate}
/// {@macro pulumi_edge_get_instance_args_doc}
class const GetInstanceArgs({
  /// Name of the instance
  required final pulumi.Input<String> instanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the solution
  required final pulumi.Input<String> solutionName,

  /// Name of the target
  required final pulumi.Input<String> targetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': instanceName,
      'resourceGroupName': resourceGroupName,
      'solutionName': solutionName,
      'targetName': targetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      solutionName: pulumi.decodeInput(
        map['solutionName'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
    );
  }
}
