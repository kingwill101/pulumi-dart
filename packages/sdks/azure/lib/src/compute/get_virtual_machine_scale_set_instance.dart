// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualMachineScaleSetInstance({
  /// The Hostname of this Virtual Machine.
  required final pulumi.Input<String> computerName,

  /// The Instance ID of this Virtual Machine.
  required final pulumi.Input<String> instanceId,

  /// Whether the latest model has been applied to this Virtual Machine.
  required final pulumi.Input<bool> latestModelApplied,

  /// The name of this Virtual Machine Scale Set.
  required final pulumi.Input<String> name,

  /// The power state of the virtual machine.
  required final pulumi.Input<String> powerState,

  /// The Primary Private IP Address assigned to this Virtual Machine.
  required final pulumi.Input<String> privateIpAddress,

  /// A list of Private IP Addresses assigned to this Virtual Machine.
  required final pulumi.Input<List<String>> privateIpAddresses,

  /// A `publicIpAddress` block as defined below.
  required final pulumi.Input<String> publicIpAddress,

  /// A list of the Public IP Addresses assigned to this Virtual Machine.
  required final pulumi.Input<List<String>> publicIpAddresses,

  /// The unique ID of the virtual machine.
  required final pulumi.Input<String> virtualMachineId,

  /// The zones of the virtual machine.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computerName': computerName,
      'instanceId': instanceId,
      'latestModelApplied': latestModelApplied,
      'name': name,
      'powerState': powerState,
      'privateIpAddress': privateIpAddress,
      'privateIpAddresses': privateIpAddresses,
      'publicIpAddress': publicIpAddress,
      'publicIpAddresses': publicIpAddresses,
      'virtualMachineId': virtualMachineId,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computerName: pulumi.decodeInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      latestModelApplied: pulumi.decodeInput(
        map['latestModelApplied'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      powerState: pulumi.decodeInput(map['powerState'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddresses: pulumi.decodeInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpAddress: pulumi.decodeInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
