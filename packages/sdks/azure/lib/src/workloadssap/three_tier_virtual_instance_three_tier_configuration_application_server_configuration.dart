// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'three_tier_virtual_instance_three_tier_configuration_application_server_configuration_virtual_machine_configuration.dart';

class const ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfiguration({
  /// The number of instances for the Application Server. Possible values are at least `1`. Changing this forces a new resource to be created.
  required final pulumi.Input<int> instanceCount,

  /// The resource ID of the Subnet for the Application Server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,

  /// A `virtualMachineConfiguration` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfiguration
  >
  virtualMachineConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': instanceCount,
      'subnetId': subnetId,
      'virtualMachineConfiguration':
          pulumi.Input.mapInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfiguration,
            Map<String, dynamic>
          >(virtualMachineConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      virtualMachineConfiguration: pulumi.decodeObjectInput(
        map['virtualMachineConfiguration'],
        ThreeTierVirtualInstanceThreeTierConfigurationApplicationServerConfigurationVirtualMachineConfiguration
            .fromMap,
      ),
    );
  }
}
