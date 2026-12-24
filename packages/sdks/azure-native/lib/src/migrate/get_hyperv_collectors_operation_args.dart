// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_hyperv_collectors_operation_args_doc}
/// Arguments for getHypervCollectorsOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_hyperv_collectors_operation_args_doc}
class const GetHypervCollectorsOperationArgs({
  /// Hyper-V collector ARM name
  required final pulumi.Input<String> hypervCollectorName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hypervCollectorName': hypervCollectorName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hypervCollectorName: pulumi.decodeInput(
        map['hypervCollectorName'],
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
