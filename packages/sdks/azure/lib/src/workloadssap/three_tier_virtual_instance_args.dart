// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'three_tier_virtual_instance_identity.dart';
import 'three_tier_virtual_instance_three_tier_configuration.dart';

/// {@template pulumi_workloadssap_three_tier_virtual_instance_three_tier_virtual_instance_args_doc}
/// The set of arguments for ThreeTierVirtualInstance.
/// {@endtemplate}
/// {@macro pulumi_workloadssap_three_tier_virtual_instance_three_tier_virtual_instance_args_doc}
class const ThreeTierVirtualInstanceArgs({
  /// The Geo-Location where the SAP system is to be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appLocation,

  /// The environment type for the SAP Three Tier Virtual Instance. Possible values are `NonProd` and `Prod`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> environment,

  /// An `identity` block as defined below.
  final pulumi.Input<ThreeTierVirtualInstanceIdentity?>? identity,

  /// The Azure Region where the SAP Three Tier Virtual Instance should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the managed Resource Group for the SAP Three Tier Virtual Instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedResourceGroupName,

  /// The network access type for managed resources. Possible values are `Private` and `Public`. Defaults to `Public`.
  final pulumi.Input<String?>? managedResourcesNetworkAccessType,

  /// Specifies the name of this SAP Three Tier Virtual Instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the SAP Three Tier Virtual Instance should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The FQDN of the SAP system. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sapFqdn,

  /// The SAP Product type for the SAP Three Tier Virtual Instance. Possible values are `ECC`, `Other` and `S4HANA`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sapProduct,

  /// A mapping of tags which should be assigned to the SAP Three Tier Virtual Instance.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `threeTierConfiguration` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<ThreeTierVirtualInstanceThreeTierConfiguration>
  threeTierConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': appLocation,
      'environment': environment,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ThreeTierVirtualInstanceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'managedResourceGroupName': ?managedResourceGroupName,
      'managedResourcesNetworkAccessType': ?managedResourcesNetworkAccessType,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sapFqdn': sapFqdn,
      'sapProduct': sapProduct,
      'tags': ?tags,
      'threeTierConfiguration':
          pulumi.Input.mapInputValue<
            ThreeTierVirtualInstanceThreeTierConfiguration,
            Map<String, dynamic>
          >(threeTierConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLocation: pulumi.decodeInput(map['appLocation'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ThreeTierVirtualInstanceIdentity.fromMap,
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threeTierConfiguration: pulumi.decodeObjectInput(
        map['threeTierConfiguration'],
        ThreeTierVirtualInstanceThreeTierConfiguration.fromMap,
      ),
    );
  }
}
