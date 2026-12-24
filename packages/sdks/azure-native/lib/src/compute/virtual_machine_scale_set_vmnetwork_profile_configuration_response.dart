// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_scale_set_network_configuration_response.dart';

/// Describes a virtual machine scale set VM network profile.
class const VirtualMachineScaleSetVMNetworkProfileConfigurationResponse({
  /// The list of network configurations.
  final pulumi.Input<List<VirtualMachineScaleSetNetworkConfigurationResponse>?>?
  networkInterfaceConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaceConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineScaleSetNetworkConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaceConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineScaleSetNetworkConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaceConfigurations: pulumi.decodeOptionalInput(
        map['networkInterfaceConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineScaleSetNetworkConfigurationResponse.fromMap,
        ),
      ),
    );
  }
}
