// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_solution_plan.dart';

/// {@template pulumi_operationalinsights_analytics_solution_analytics_solution_args_doc}
/// The set of arguments for AnalyticsSolution.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_analytics_solution_analytics_solution_args_doc}
class const AnalyticsSolutionArgs({
  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `plan` block as documented below.
  required final pulumi.Input<AnalyticsSolutionPlan> plan,

  /// The name of the resource group in which the Log Analytics solution is created. Changing this forces a new resource to be created. Note: The solution and its related workspace can only exist in the same resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the name of the solution to be deployed. See [here for options](https://docs.microsoft.com/azure/log-analytics/log-analytics-add-solutions).Changing this forces a new resource to be created.
  required final pulumi.Input<String> solutionName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The full name of the Log Analytics workspace with which the solution will be linked. Changing this forces a new resource to be created.
  required final pulumi.Input<String> workspaceName,

  /// The full resource ID of the Log Analytics workspace with which the solution will be linked. Changing this forces a new resource to be created.
  required final pulumi.Input<String> workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'plan':
          pulumi.Input.mapInputValue<
            AnalyticsSolutionPlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'solutionName': solutionName,
      'tags': ?tags,
      'workspaceName': workspaceName,
      'workspaceResourceId': workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeObjectInput(
        map['plan'],
        AnalyticsSolutionPlan.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      solutionName: pulumi.decodeInput(
        map['solutionName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
      workspaceResourceId: pulumi.decodeInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
