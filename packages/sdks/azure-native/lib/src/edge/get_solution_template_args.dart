// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_solution_template_args_doc}
/// Arguments for getSolutionTemplate.
/// {@endtemplate}
/// {@macro pulumi_edge_get_solution_template_args_doc}
class const GetSolutionTemplateArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the SolutionTemplate
  required final pulumi.Input<String> solutionTemplateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'solutionTemplateName': solutionTemplateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      solutionTemplateName: pulumi.decodeInput(
        map['solutionTemplateName'],
        pulumi.decodeString,
      ),
    );
  }
}
