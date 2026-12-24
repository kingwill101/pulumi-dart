// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_solution_config_args_doc}
/// Arguments for getSolutionConfig.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_solution_config_args_doc}
class const GetSolutionConfigArgs({
  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> migrateProjectName,

  /// Name of the Azure Resource Group that migrate project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Unique name of a migration solution within a migrate project.
  required final pulumi.Input<String> solutionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrateProjectName': migrateProjectName,
      'resourceGroupName': resourceGroupName,
      'solutionName': solutionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrateProjectName: pulumi.decodeInput(
        map['migrateProjectName'],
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
    );
  }
}
