// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rgconfiguration.dart';
import 'sapvirtual_instance_identity.dart';

/// {@template pulumi_workloads_sap_virtual_instance_args_doc}
/// The set of arguments for SapVirtualInstance.
/// {@endtemplate}
/// {@macro pulumi_workloads_sap_virtual_instance_args_doc}
class const SapVirtualInstanceArgs({
  /// Defines if the SAP system is being created using Azure Center for SAP solutions (ACSS) or if an existing SAP system is being registered with ACSS
  required final pulumi.Input<dynamic> configuration,

  /// Defines the environment type - Production/Non Production.
  required final pulumi.Input<dynamic> environment,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<SAPVirtualInstanceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Managed resource group configuration
  final pulumi.Input<ManagedRGConfiguration?>?
  managedResourceGroupConfiguration,

  /// Specifies the network access configuration for the resources that will be deployed in the Managed Resource Group. The options to choose from are Public and Private. If 'Private' is chosen, the Storage Account service tag should be enabled on the subnets in which the SAP VMs exist. This is required for establishing connectivity between VM extensions and the managed resource group storage account. This setting is currently applicable only to Storage Account. Learn more here https://go.microsoft.com/fwlink/?linkid=2247228
  final pulumi.Input<dynamic>? managedResourcesNetworkAccessType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Defines the SAP Product type.
  required final pulumi.Input<dynamic> sapProduct,

  /// The name of the Virtual Instances for SAP solutions resource
  final pulumi.Input<String?>? sapVirtualInstanceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration': configuration,
      'environment': environment,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SAPVirtualInstanceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'managedResourceGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedRGConfiguration,
            Map<String, dynamic>
          >(managedResourceGroupConfiguration, (value) => value.toMap()),
      'managedResourcesNetworkAccessType': ?managedResourcesNetworkAccessType,
      'resourceGroupName': resourceGroupName,
      'sapProduct': sapProduct,
      'sapVirtualInstanceName': ?sapVirtualInstanceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeInput(map['configuration'], (value) => value),
      environment: pulumi.decodeInput(map['environment'], (value) => value),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SAPVirtualInstanceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedResourceGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroupConfiguration'],
        ManagedRGConfiguration.fromMap,
      ),
      managedResourcesNetworkAccessType: pulumi.decodeOptionalInput(
        map['managedResourcesNetworkAccessType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sapProduct: pulumi.decodeInput(map['sapProduct'], (value) => value),
      sapVirtualInstanceName: pulumi.decodeOptionalInput(
        map['sapVirtualInstanceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
