// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_failover_group_args_doc}
/// Arguments for getFailoverGroup.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_failover_group_args_doc}
class const GetFailoverGroupArgs({
  /// The name of the Failover Group
  required final pulumi.Input<String> failoverGroupName,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Managed Instance
  required final pulumi.Input<String> sqlManagedInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverGroupName': failoverGroupName,
      'resourceGroupName': resourceGroupName,
      'sqlManagedInstanceName': sqlManagedInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverGroupName: pulumi.decodeInput(
        map['failoverGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlManagedInstanceName: pulumi.decodeInput(
        map['sqlManagedInstanceName'],
        pulumi.decodeString,
      ),
    );
  }
}
