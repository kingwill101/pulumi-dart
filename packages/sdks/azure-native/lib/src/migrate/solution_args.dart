// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'solution_properties.dart';

/// {@template pulumi_migrate_solution_args_doc}
/// The set of arguments for Solution.
/// {@endtemplate}
/// {@macro pulumi_migrate_solution_args_doc}
class const SolutionArgs({
  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> migrateProjectName,

  /// Gets or sets the properties of the solution.
  final pulumi.Input<SolutionProperties?>? properties,

  /// Name of the Azure Resource Group that migrate project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Unique name of a migration solution within a migrate project.
  final pulumi.Input<String?>? solutionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrateProjectName': migrateProjectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SolutionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'solutionName': ?solutionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrateProjectName: pulumi.decodeInput(
        map['migrateProjectName'],
        pulumi.decodeString,
      ),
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
    );
  }
}
