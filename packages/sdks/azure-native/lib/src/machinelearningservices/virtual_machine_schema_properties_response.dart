// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_ssh_credentials_response.dart';

class const VirtualMachineSchemaPropertiesResponse({
  /// Public IP address of the virtual machine.
  final pulumi.Input<String?>? address,

  /// Admin credentials for virtual machine
  final pulumi.Input<VirtualMachineSshCredentialsResponse?>?
  administratorAccount,

  /// Indicates whether this compute will be used for running notebooks.
  final pulumi.Input<bool?>? isNotebookInstanceCompute,

  /// Notebook server port open for ssh connections.
  final pulumi.Input<int?>? notebookServerPort,

  /// Port open for ssh connections.
  final pulumi.Input<int?>? sshPort,

  /// Virtual Machine size
  final pulumi.Input<String?>? virtualMachineSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'administratorAccount':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineSshCredentialsResponse,
            Map<String, dynamic>
          >(administratorAccount, (value) => value.toMap()),
      'isNotebookInstanceCompute': ?isNotebookInstanceCompute,
      'notebookServerPort': ?notebookServerPort,
      'sshPort': ?sshPort,
      'virtualMachineSize': ?virtualMachineSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      administratorAccount: pulumi.decodeOptionalObjectInput(
        map['administratorAccount'],
        VirtualMachineSshCredentialsResponse.fromMap,
      ),
      isNotebookInstanceCompute: pulumi.decodeOptionalInput(
        map['isNotebookInstanceCompute'],
        pulumi.decodeBool,
      ),
      notebookServerPort: pulumi.decodeOptionalInput(
        map['notebookServerPort'],
        pulumi.decodeInt,
      ),
      sshPort: pulumi.decodeOptionalInput(map['sshPort'], pulumi.decodeInt),
      virtualMachineSize: pulumi.decodeOptionalInput(
        map['virtualMachineSize'],
        pulumi.decodeString,
      ),
    );
  }
}
