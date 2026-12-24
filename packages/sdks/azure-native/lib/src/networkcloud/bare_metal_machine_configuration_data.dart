// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrative_credentials.dart';

class const BareMetalMachineConfigurationData({
  /// The credentials of the baseboard management controller on this bare metal machine. The password field is expected to be an Azure Key Vault key URL. Until the cluster is converted to utilize managed identity by setting the secret archive settings, the actual password value should be provided instead.
  required final pulumi.Input<AdministrativeCredentials> bmcCredentials,

  /// The MAC address of the BMC for this machine.
  required final pulumi.Input<String> bmcMacAddress,

  /// The MAC address associated with the PXE NIC card.
  required final pulumi.Input<String> bootMacAddress,

  /// The free-form additional information about the machine, e.g. an asset tag.
  final pulumi.Input<String?>? machineDetails,

  /// The user-provided name for the bare metal machine created from this specification.
  /// If not provided, the machine name will be generated programmatically.
  final pulumi.Input<String?>? machineName,

  /// The slot the physical machine is in the rack based on the BOM configuration.
  required final pulumi.Input<double> rackSlot,

  /// The serial number of the machine. Hardware suppliers may use an alternate value. For example, service tag.
  required final pulumi.Input<String> serialNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bmcCredentials':
          pulumi.Input.mapInputValue<
            AdministrativeCredentials,
            Map<String, dynamic>
          >(bmcCredentials, (value) => value.toMap()),
      'bmcMacAddress': bmcMacAddress,
      'bootMacAddress': bootMacAddress,
      'machineDetails': ?machineDetails,
      'machineName': ?machineName,
      'rackSlot': rackSlot,
      'serialNumber': serialNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      machineDetails: pulumi.decodeOptionalInput(
        map['machineDetails'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeOptionalInput(
        map['machineName'],
        pulumi.decodeString,
      ),
      rackSlot: pulumi.decodeInput(map['rackSlot'], pulumi.decodeNumber),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
