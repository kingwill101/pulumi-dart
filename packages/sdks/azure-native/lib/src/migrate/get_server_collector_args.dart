// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_server_collector_args_doc}
/// Arguments for getServerCollector.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_server_collector_args_doc}
class const GetServerCollectorArgs({
  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> projectName,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Unique name of a Server collector within a project.
  required final pulumi.Input<String> serverCollectorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'serverCollectorName': serverCollectorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverCollectorName: pulumi.decodeInput(
        map['serverCollectorName'],
        pulumi.decodeString,
      ),
    );
  }
}
