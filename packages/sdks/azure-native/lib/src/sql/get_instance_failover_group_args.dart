// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_instance_failover_group_args_doc}
/// Arguments for getInstanceFailoverGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_get_instance_failover_group_args_doc}
class const GetInstanceFailoverGroupArgs({
  /// The name of the failover group.
  required final pulumi.Input<String> failoverGroupName,

  /// The name of the region where the resource is located.
  required final pulumi.Input<String> locationName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverGroupName': failoverGroupName,
      'locationName': locationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverGroupName: pulumi.decodeInput(
        map['failoverGroupName'],
        pulumi.decodeString,
      ),
      locationName: pulumi.decodeInput(
        map['locationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
