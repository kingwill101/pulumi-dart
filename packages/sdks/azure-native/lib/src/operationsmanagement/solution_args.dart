// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'solution_plan.dart';
import 'solution_properties.dart';

/// {@template pulumi_operationsmanagement_solution_args_doc}
/// The set of arguments for Solution.
/// {@endtemplate}
/// {@macro pulumi_operationsmanagement_solution_args_doc}
class const SolutionArgs({
  /// Resource location
  final pulumi.Input<String?>? location,

  /// Plan for solution object supported by the OperationsManagement resource provider.
  final pulumi.Input<SolutionPlan?>? plan,

  /// Properties for solution object supported by the OperationsManagement resource provider.
  final pulumi.Input<SolutionProperties?>? properties,

  /// The name of the resource group to get. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// User Solution Name.
  final pulumi.Input<String?>? solutionName,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            SolutionPlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SolutionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'solutionName': ?solutionName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], SolutionPlan.fromMap),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SolutionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      solutionName: pulumi.decodeOptionalInput(
        map['solutionName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
