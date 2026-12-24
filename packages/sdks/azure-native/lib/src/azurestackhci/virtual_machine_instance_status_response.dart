// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_instance_status_provisioning_status_response.dart';

/// The observed state of virtual machine instances
class const VirtualMachineInstanceStatusResponse({
  /// VirtualMachine provisioning error code
  final pulumi.Input<String?>? errorCode,

  /// Descriptive error message
  final pulumi.Input<String?>? errorMessage,

  /// The power state of the virtual machine instance
  final pulumi.Input<String?>? powerState,

  /// Provisioning status of the virtual machine instance
  final pulumi.Input<VirtualMachineInstanceStatusProvisioningStatusResponse?>?
  provisioningStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
      'powerState': ?powerState,
      'provisioningStatus':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstanceStatusProvisioningStatusResponse,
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
        VirtualMachineInstanceStatusProvisioningStatusResponse.fromMap,
      ),
    );
  }
}
