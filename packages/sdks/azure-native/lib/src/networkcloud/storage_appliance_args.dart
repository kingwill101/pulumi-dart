// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrative_credentials.dart';
import 'extended_location.dart';

/// {@template pulumi_networkcloud_storage_appliance_args_doc}
/// The set of arguments for StorageAppliance.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_storage_appliance_args_doc}
class const StorageApplianceArgs({
  /// The credentials of the administrative interface on this storage appliance.
  required final pulumi.Input<AdministrativeCredentials>
  administratorCredentials,

  /// The extended location of the cluster associated with the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource ID of the rack where this storage appliance resides.
  required final pulumi.Input<String> rackId,

  /// The slot the storage appliance is in the rack based on the BOM configuration.
  required final pulumi.Input<double> rackSlot,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The serial number for the storage appliance.
  required final pulumi.Input<String> serialNumber,

  /// The name of the storage appliance.
  final pulumi.Input<String?>? storageApplianceName,

  /// The SKU for the storage appliance.
  required final pulumi.Input<String> storageApplianceSkuId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorCredentials':
          pulumi.Input.mapInputValue<
            AdministrativeCredentials,
            Map<String, dynamic>
          >(administratorCredentials, (value) => value.toMap()),
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'rackId': rackId,
      'rackSlot': rackSlot,
      'resourceGroupName': resourceGroupName,
      'serialNumber': serialNumber,
      'storageApplianceName': ?storageApplianceName,
      'storageApplianceSkuId': storageApplianceSkuId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorCredentials: pulumi.decodeObjectInput(
        map['administratorCredentials'],
        AdministrativeCredentials.fromMap,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      rackId: pulumi.decodeInput(map['rackId'], pulumi.decodeString),
      rackSlot: pulumi.decodeInput(map['rackSlot'], pulumi.decodeNumber),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      storageApplianceName: pulumi.decodeOptionalInput(
        map['storageApplianceName'],
        pulumi.decodeString,
      ),
      storageApplianceSkuId: pulumi.decodeInput(
        map['storageApplianceSkuId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
