// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_solution_version_args_doc}
/// Arguments for getSolutionVersion.
/// {@endtemplate}
/// {@macro pulumi_edge_get_solution_version_args_doc}
class const GetSolutionVersionArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the solution
  required final pulumi.Input<String> solutionName,

  /// Name of the solution version
  required final pulumi.Input<String> solutionVersionName,

  /// Name of the target
  required final pulumi.Input<String> targetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'solutionName': solutionName,
      'solutionVersionName': solutionVersionName,
      'targetName': targetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      solutionName: pulumi.decodeInput(
        map['solutionName'],
        pulumi.decodeString,
      ),
      solutionVersionName: pulumi.decodeInput(
        map['solutionVersionName'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
    );
  }
}
