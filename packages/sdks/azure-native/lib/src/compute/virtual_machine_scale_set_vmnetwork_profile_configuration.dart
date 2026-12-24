// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_scale_set_network_configuration.dart';

/// Describes a virtual machine scale set VM network profile.
class const VirtualMachineScaleSetVMNetworkProfileConfiguration({
  /// The list of network configurations.
  final pulumi.Input<List<VirtualMachineScaleSetNetworkConfiguration>?>?
  networkInterfaceConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaceConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineScaleSetNetworkConfiguration>,
            List<Map<String, dynamic>>
          >(
            networkInterfaceConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineScaleSetNetworkConfiguration,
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
          VirtualMachineScaleSetNetworkConfiguration.fromMap,
        ),
      ),
    );
  }
}
