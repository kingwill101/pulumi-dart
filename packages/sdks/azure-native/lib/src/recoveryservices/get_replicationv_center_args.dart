// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recoveryservices_get_replicationv_center_args_doc}
/// Arguments for getReplicationvCenter.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_get_replicationv_center_args_doc}
class const GetReplicationvCenterArgs({
  /// Fabric name.
  required final pulumi.Input<String> fabricName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,

  /// vcenter name.
  required final pulumi.Input<String> vcenterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'vcenterName': vcenterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      vcenterName: pulumi.decodeInput(map['vcenterName'], pulumi.decodeString),
    );
  }
}
