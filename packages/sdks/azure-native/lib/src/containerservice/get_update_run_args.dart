// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_update_run_args_doc}
/// Arguments for getUpdateRun.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_update_run_args_doc}
class const GetUpdateRunArgs({
  /// The name of the Fleet resource.
  required final pulumi.Input<String> fleetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the UpdateRun resource.
  required final pulumi.Input<String> updateRunName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'resourceGroupName': resourceGroupName,
      'updateRunName': updateRunName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      updateRunName: pulumi.decodeInput(
        map['updateRunName'],
        pulumi.decodeString,
      ),
    );
  }
}
