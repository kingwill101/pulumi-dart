// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_import_collector_args_doc}
/// Arguments for getImportCollector.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_import_collector_args_doc}
class const GetImportCollectorArgs({
  /// Unique name of a Import collector within a project.
  required final pulumi.Input<String> importCollectorName,

  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> projectName,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'importCollectorName': importCollectorName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importCollectorName: pulumi.decodeInput(
        map['importCollectorName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
