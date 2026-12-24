// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_configuration_response.dart';

/// Gets or sets the application server configuration.
class const ApplicationServerConfigurationResponse({
  /// The number of app server instances.
  required final pulumi.Input<double> instanceCount,

  /// The subnet id.
  required final pulumi.Input<String> subnetId,

  /// Gets or sets the virtual machine configuration.
  required final pulumi.Input<VirtualMachineConfigurationResponse>
  virtualMachineConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': instanceCount,
      'subnetId': subnetId,
      'virtualMachineConfiguration':
          pulumi.Input.mapInputValue<
            VirtualMachineConfigurationResponse,
            Map<String, dynamic>
          >(virtualMachineConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeInput(
        map['instanceCount'],
        pulumi.decodeNumber,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      virtualMachineConfiguration: pulumi.decodeObjectInput(
        map['virtualMachineConfiguration'],
        VirtualMachineConfigurationResponse.fromMap,
      ),
    );
  }
}
