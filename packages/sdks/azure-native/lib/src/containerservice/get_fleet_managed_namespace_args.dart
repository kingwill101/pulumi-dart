// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_fleet_managed_namespace_args_doc}
/// Arguments for getFleetManagedNamespace.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_fleet_managed_namespace_args_doc}
class const GetFleetManagedNamespaceArgs({
  /// The name of the Fleet resource.
  required final pulumi.Input<String> fleetName,

  /// The name of the fleet managed namespace resource.
  required final pulumi.Input<String> managedNamespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'managedNamespaceName': managedNamespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      managedNamespaceName: pulumi.decodeInput(
        map['managedNamespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
