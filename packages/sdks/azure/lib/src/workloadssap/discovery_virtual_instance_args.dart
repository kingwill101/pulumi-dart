// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovery_virtual_instance_identity.dart';

/// {@template pulumi_workloadssap_discovery_virtual_instance_discovery_virtual_instance_args_doc}
/// The set of arguments for DiscoveryVirtualInstance.
/// {@endtemplate}
/// {@macro pulumi_workloadssap_discovery_virtual_instance_discovery_virtual_instance_args_doc}
class const DiscoveryVirtualInstanceArgs({
  /// The ID of the Virtual Machine of the Central Server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> centralServerVirtualMachineId,

  /// The environment type for the SAP Discovery Virtual Instance. Possible values are `NonProd` and `Prod`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> environment,

  /// An `identity` block as defined below.
  final pulumi.Input<DiscoveryVirtualInstanceIdentity?>? identity,

  /// The Azure Region where the SAP Discovery Virtual Instance should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the managed Resource Group for the SAP Discovery Virtual Instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedResourceGroupName,

  /// The network access type for managed resources. Possible values are `Private` and `Public`. Defaults to `Public`.
  final pulumi.Input<String?>? managedResourcesNetworkAccessType,

  /// The name of the custom Storage Account created by the service in the managed Resource Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedStorageAccountName,

  /// Specifies the name of the SAP Discovery Virtual Instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the SAP Discovery Virtual Instance should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The SAP Product type for the SAP Discovery Virtual Instance. Possible values are `ECC`, `Other` and `S4HANA`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sapProduct,

  /// A mapping of tags which should be assigned to the SAP Discovery Virtual Instance.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'centralServerVirtualMachineId': centralServerVirtualMachineId,
      'environment': environment,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveryVirtualInstanceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'managedResourceGroupName': ?managedResourceGroupName,
      'managedResourcesNetworkAccessType': ?managedResourcesNetworkAccessType,
      'managedStorageAccountName': ?managedStorageAccountName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sapProduct': sapProduct,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      centralServerVirtualMachineId: pulumi.decodeInput(
        map['centralServerVirtualMachineId'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        DiscoveryVirtualInstanceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedResourceGroupName: pulumi.decodeOptionalInput(
        map['managedResourceGroupName'],
        pulumi.decodeString,
      ),
      managedResourcesNetworkAccessType: pulumi.decodeOptionalInput(
        map['managedResourcesNetworkAccessType'],
        pulumi.decodeString,
      ),
      managedStorageAccountName: pulumi.decodeOptionalInput(
        map['managedStorageAccountName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sapProduct: pulumi.decodeInput(map['sapProduct'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
