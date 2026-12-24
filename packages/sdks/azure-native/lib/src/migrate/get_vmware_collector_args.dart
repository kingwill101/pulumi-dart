// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_vmware_collector_args_doc}
/// Arguments for getVMwareCollector.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_vmware_collector_args_doc}
class const GetVMwareCollectorArgs({
  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> projectName,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Unique name of a VMware collector within a project.
  required final pulumi.Input<String> vmWareCollectorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'vmWareCollectorName': vmWareCollectorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmWareCollectorName: pulumi.decodeInput(
        map['vmWareCollectorName'],
        pulumi.decodeString,
      ),
    );
  }
}
