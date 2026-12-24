// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_hyper_vcollector_args_doc}
/// Arguments for getHyperVCollector.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_hyper_vcollector_args_doc}
class const GetHyperVCollectorArgs({
  /// Unique name of a Hyper-V collector within a project.
  required final pulumi.Input<String> hyperVCollectorName,

  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> projectName,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hyperVCollectorName': hyperVCollectorName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hyperVCollectorName: pulumi.decodeInput(
        map['hyperVCollectorName'],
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
