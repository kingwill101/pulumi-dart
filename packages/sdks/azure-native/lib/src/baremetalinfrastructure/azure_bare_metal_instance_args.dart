// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hardware_profile.dart';
import 'network_profile.dart';
import 'osprofile.dart';
import 'storage_profile.dart';

/// {@template pulumi_baremetalinfrastructure_azure_bare_metal_instance_args_doc}
/// The set of arguments for AzureBareMetalInstance.
/// {@endtemplate}
/// {@macro pulumi_baremetalinfrastructure_azure_bare_metal_instance_args_doc}
class const AzureBareMetalInstanceArgs({
  /// Specifies the Azure Bare Metal Instance unique ID.
  final pulumi.Input<String?>? azureBareMetalInstanceId,

  /// Name of the Azure Bare Metal Instance, also known as the ResourceName.
  final pulumi.Input<String?>? azureBareMetalInstanceName,

  /// Specifies the hardware settings for the Azure Bare Metal Instance.
  final pulumi.Input<HardwareProfile?>? hardwareProfile,

  /// Hardware revision of an Azure Bare Metal Instance
  final pulumi.Input<String?>? hwRevision,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Specifies the network settings for the Azure Bare Metal Instance.
  final pulumi.Input<NetworkProfile?>? networkProfile,

  /// Specifies the operating system settings for the Azure Bare Metal Instance.
  final pulumi.Input<OSProfile?>? osProfile,

  /// ARM ID of another AzureBareMetalInstance that will share a network with this AzureBareMetalInstance
  final pulumi.Input<String?>? partnerNodeId,

  /// Resource power state
  final pulumi.Input<dynamic>? powerState,

  /// Resource proximity placement group
  final pulumi.Input<String?>? proximityPlacementGroup,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the storage settings for the Azure Bare Metal Instance disks.
  final pulumi.Input<StorageProfile?>? storageProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBareMetalInstanceId': ?azureBareMetalInstanceId,
      'azureBareMetalInstanceName': ?azureBareMetalInstanceName,
      'hardwareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            HardwareProfile,
            Map<String, dynamic>
          >(hardwareProfile, (value) => value.toMap()),
      'hwRevision': ?hwRevision,
      'location': ?location,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<OSProfile, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'partnerNodeId': ?partnerNodeId,
      'powerState': ?powerState,
      'proximityPlacementGroup': ?proximityPlacementGroup,
      'resourceGroupName': resourceGroupName,
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBareMetalInstanceId: pulumi.decodeOptionalInput(
        map['azureBareMetalInstanceId'],
        pulumi.decodeString,
      ),
      azureBareMetalInstanceName: pulumi.decodeOptionalInput(
        map['azureBareMetalInstanceName'],
        pulumi.decodeString,
      ),
      hardwareProfile: pulumi.decodeOptionalObjectInput(
        map['hardwareProfile'],
        HardwareProfile.fromMap,
      ),
      hwRevision: pulumi.decodeOptionalInput(
        map['hwRevision'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfile.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OSProfile.fromMap,
      ),
      partnerNodeId: pulumi.decodeOptionalInput(
        map['partnerNodeId'],
        pulumi.decodeString,
      ),
      powerState: pulumi.decodeOptionalInput(
        map['powerState'],
        (value) => value,
      ),
      proximityPlacementGroup: pulumi.decodeOptionalInput(
        map['proximityPlacementGroup'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
