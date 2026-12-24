// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_vmware_collectors_operation_args_doc}
/// Arguments for getVmwareCollectorsOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_vmware_collectors_operation_args_doc}
class const GetVmwareCollectorsOperationArgs({
  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// VMware collector ARM name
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
