// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_operationsmanagement_get_solution_args_doc}
/// Arguments for getSolution.
/// {@endtemplate}
/// {@macro pulumi_operationsmanagement_get_solution_args_doc}
class const GetSolutionArgs({
  /// The name of the resource group to get. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// User Solution Name.
  required final pulumi.Input<String> solutionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'solutionName': solutionName,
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
    );
  }
}
