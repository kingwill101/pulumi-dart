// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_distributed_availability_group_args_doc}
/// Arguments for getDistributedAvailabilityGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_get_distributed_availability_group_args_doc}
class const GetDistributedAvailabilityGroupArgs({
  /// The distributed availability group name.
  required final pulumi.Input<String> distributedAvailabilityGroupName,

  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributedAvailabilityGroupName': distributedAvailabilityGroupName,
      'managedInstanceName': managedInstanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributedAvailabilityGroupName: pulumi.decodeInput(
        map['distributedAvailabilityGroupName'],
        pulumi.decodeString,
      ),
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
