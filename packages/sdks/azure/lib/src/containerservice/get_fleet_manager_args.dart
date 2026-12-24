// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_fleet_manager_get_fleet_manager_args_doc}
/// Arguments for getFleetManager.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_fleet_manager_get_fleet_manager_args_doc}
class const GetFleetManagerArgs({
  /// The name of this Kubernetes Fleet Manager.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Kubernetes Fleet Manager exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
