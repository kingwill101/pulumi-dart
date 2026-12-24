// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_configuration_response.dart';

/// Deployment configuration properties.
class const DeploymentConfigurationResponse({
  /// The configuration for compute nodes in a pool based on the Azure Virtual Machines infrastructure.
  final pulumi.Input<VirtualMachineConfigurationResponse?>?
  virtualMachineConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'virtualMachineConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineConfigurationResponse,
            Map<String, dynamic>
          >(virtualMachineConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualMachineConfiguration: pulumi.decodeOptionalObjectInput(
        map['virtualMachineConfiguration'],
        VirtualMachineConfigurationResponse.fromMap,
      ),
    );
  }
}
