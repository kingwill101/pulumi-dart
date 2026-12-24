// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'single_node_virtual_instance_identity.dart';
import 'single_node_virtual_instance_single_server_configuration.dart';

/// {@template pulumi_workloadssap_single_node_virtual_instance_single_node_virtual_instance_args_doc}
/// The set of arguments for SingleNodeVirtualInstance.
/// {@endtemplate}
/// {@macro pulumi_workloadssap_single_node_virtual_instance_single_node_virtual_instance_args_doc}
class const SingleNodeVirtualInstanceArgs({
  /// The Geo-Location where the SAP system is to be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appLocation,

  /// The environment type for the SAP Single Node Virtual Instance. Possible values are `NonProd` and `Prod`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> environment,

  /// An `identity` block as defined below.
  final pulumi.Input<SingleNodeVirtualInstanceIdentity?>? identity,

  /// The Azure Region where the SAP Single Node Virtual Instance should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the managed Resource Group for the SAP Single Node Virtual Instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedResourceGroupName,

  /// The network access type for managed resources. Possible values are `Private` and `Public`. Defaults to `Public`.
  final pulumi.Input<String?>? managedResourcesNetworkAccessType,

  /// Specifies the name of this SAP Single Node Virtual Instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the SAP Single Node Virtual Instance should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The fully qualified domain name for the SAP system. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sapFqdn,

  /// The SAP Product type for the SAP Single Node Virtual Instance. Possible values are `ECC`, `Other` and `S4HANA`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sapProduct,

  /// A `singleServerConfiguration` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    SingleNodeVirtualInstanceSingleServerConfiguration
  >
  singleServerConfiguration,

  /// A mapping of tags which should be assigned to the SAP Single Node Virtual Instance.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': appLocation,
      'environment': environment,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SingleNodeVirtualInstanceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'managedResourceGroupName': ?managedResourceGroupName,
      'managedResourcesNetworkAccessType': ?managedResourcesNetworkAccessType,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sapFqdn': sapFqdn,
      'sapProduct': sapProduct,
      'singleServerConfiguration':
          pulumi.Input.mapInputValue<
            SingleNodeVirtualInstanceSingleServerConfiguration,
            Map<String, dynamic>
          >(singleServerConfiguration, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLocation: pulumi.decodeInput(map['appLocation'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SingleNodeVirtualInstanceIdentity.fromMap,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sapFqdn: pulumi.decodeInput(map['sapFqdn'], pulumi.decodeString),
      sapProduct: pulumi.decodeInput(map['sapProduct'], pulumi.decodeString),
      singleServerConfiguration: pulumi.decodeObjectInput(
        map['singleServerConfiguration'],
        SingleNodeVirtualInstanceSingleServerConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
