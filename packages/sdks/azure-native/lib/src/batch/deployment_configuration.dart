// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_configuration.dart';

/// Deployment configuration properties.
class const DeploymentConfiguration({
  /// The configuration for compute nodes in a pool based on the Azure Virtual Machines infrastructure.
  final pulumi.Input<VirtualMachineConfiguration?>? virtualMachineConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'virtualMachineConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineConfiguration,
            Map<String, dynamic>
          >(virtualMachineConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualMachineConfiguration: pulumi.decodeOptionalObjectInput(
        map['virtualMachineConfiguration'],
        VirtualMachineConfiguration.fromMap,
      ),
    );
  }
}
