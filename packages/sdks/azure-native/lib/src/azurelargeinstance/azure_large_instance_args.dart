// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hardware_profile.dart';
import 'network_profile.dart';
import 'os_profile.dart';
import 'storage_profile.dart';

/// {@template pulumi_azurelargeinstance_azure_large_instance_args_doc}
/// The set of arguments for AzureLargeInstance.
/// {@endtemplate}
/// {@macro pulumi_azurelargeinstance_azure_large_instance_args_doc}
class const AzureLargeInstanceArgs({
  /// Specifies the Azure Large Instance unique ID.
  final pulumi.Input<String?>? azureLargeInstanceId,

  /// Name of the AzureLargeInstance.
  final pulumi.Input<String?>? azureLargeInstanceName,

  /// Specifies the hardware settings for the Azure Large Instance.
  final pulumi.Input<HardwareProfile?>? hardwareProfile,

  /// Hardware revision of an Azure Large Instance
  final pulumi.Input<String?>? hwRevision,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Specifies the network settings for the Azure Large Instance.
  final pulumi.Input<NetworkProfile?>? networkProfile,

  /// Specifies the operating system settings for the Azure Large Instance.
  final pulumi.Input<OsProfile?>? osProfile,

  /// Resource power state
  final pulumi.Input<dynamic>? powerState,

  /// Resource proximity placement group
  final pulumi.Input<String?>? proximityPlacementGroup,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the storage settings for the Azure Large Instance disks.
  final pulumi.Input<StorageProfile?>? storageProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureLargeInstanceId': ?azureLargeInstanceId,
      'azureLargeInstanceName': ?azureLargeInstanceName,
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
          ?pulumi.Input.mapOptionalInputValue<OsProfile, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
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
      azureLargeInstanceId: pulumi.decodeOptionalInput(
        map['azureLargeInstanceId'],
        pulumi.decodeString,
      ),
      azureLargeInstanceName: pulumi.decodeOptionalInput(
        map['azureLargeInstanceName'],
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
        OsProfile.fromMap,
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
