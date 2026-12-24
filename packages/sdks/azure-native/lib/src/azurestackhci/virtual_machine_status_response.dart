// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_status_response_provisioning_status.dart';

/// The observed state of virtual machines
class const VirtualMachineStatusResponse({
  /// VirtualMachine provisioning error code
  final pulumi.Input<String?>? errorCode,

  /// Descriptive error message
  final pulumi.Input<String?>? errorMessage,

  /// The power state of the virtual machine
  final pulumi.Input<String?>? powerState,
  final pulumi.Input<VirtualMachineStatusResponseProvisioningStatus?>?
  provisioningStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
      'powerState': ?powerState,
      'provisioningStatus':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineStatusResponseProvisioningStatus,
            Map<String, dynamic>
          >(provisioningStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      powerState: pulumi.decodeOptionalInput(
        map['powerState'],
        pulumi.decodeString,
      ),
      provisioningStatus: pulumi.decodeOptionalObjectInput(
        map['provisioningStatus'],
        VirtualMachineStatusResponseProvisioningStatus.fromMap,
      ),
    );
  }
}
