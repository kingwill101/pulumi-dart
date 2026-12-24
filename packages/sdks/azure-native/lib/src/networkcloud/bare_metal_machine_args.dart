// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrative_credentials.dart';
import 'extended_location.dart';

/// {@template pulumi_networkcloud_bare_metal_machine_args_doc}
/// The set of arguments for BareMetalMachine.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_bare_metal_machine_args_doc}
class const BareMetalMachineArgs({
  /// The name of the bare metal machine.
  final pulumi.Input<String?>? bareMetalMachineName,

  /// The connection string for the baseboard management controller including IP address and protocol.
  required final pulumi.Input<String> bmcConnectionString,

  /// The credentials of the baseboard management controller on this bare metal machine.
  required final pulumi.Input<AdministrativeCredentials> bmcCredentials,

  /// The MAC address of the BMC device.
  required final pulumi.Input<String> bmcMacAddress,

  /// The MAC address of a NIC connected to the PXE network.
  required final pulumi.Input<String> bootMacAddress,

  /// The extended location of the cluster associated with the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The cluster version that has been applied to this machine during deployment or a version update.
  final pulumi.Input<String?>? machineClusterVersion,

  /// The custom details provided by the customer.
  required final pulumi.Input<String> machineDetails,

  /// The OS-level hostname assigned to this machine.
  required final pulumi.Input<String> machineName,

  /// The unique internal identifier of the bare metal machine SKU.
  required final pulumi.Input<String> machineSkuId,

  /// The resource ID of the rack where this bare metal machine resides.
  required final pulumi.Input<String> rackId,

  /// The rack slot in which this bare metal machine is located, ordered from the bottom up i.e. the lowest slot is 1.
  required final pulumi.Input<double> rackSlot,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The serial number of the bare metal machine.
  required final pulumi.Input<String> serialNumber,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bareMetalMachineName': ?bareMetalMachineName,
      'bmcConnectionString': bmcConnectionString,
      'bmcCredentials':
          pulumi.Input.mapInputValue<
            AdministrativeCredentials,
            Map<String, dynamic>
          >(bmcCredentials, (value) => value.toMap()),
      'bmcMacAddress': bmcMacAddress,
      'bootMacAddress': bootMacAddress,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'machineClusterVersion': ?machineClusterVersion,
      'machineDetails': machineDetails,
      'machineName': machineName,
      'machineSkuId': machineSkuId,
      'rackId': rackId,
      'rackSlot': rackSlot,
      'resourceGroupName': resourceGroupName,
      'serialNumber': serialNumber,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bareMetalMachineName: pulumi.decodeOptionalInput(
        map['bareMetalMachineName'],
        pulumi.decodeString,
      ),
      bmcConnectionString: pulumi.decodeInput(
        map['bmcConnectionString'],
        pulumi.decodeString,
      ),
      bmcCredentials: pulumi.decodeObjectInput(
        map['bmcCredentials'],
        AdministrativeCredentials.fromMap,
      ),
      bmcMacAddress: pulumi.decodeInput(
        map['bmcMacAddress'],
        pulumi.decodeString,
      ),
      bootMacAddress: pulumi.decodeInput(
        map['bootMacAddress'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      machineClusterVersion: pulumi.decodeOptionalInput(
        map['machineClusterVersion'],
        pulumi.decodeString,
      ),
      machineDetails: pulumi.decodeInput(
        map['machineDetails'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      machineSkuId: pulumi.decodeInput(
        map['machineSkuId'],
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
