// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference.dart';
import 'virtual_machine_scale_set_network_configuration.dart';

/// Describes a virtual machine scale set network profile.
class const VirtualMachineScaleSetNetworkProfile({
  /// A reference to a load balancer probe used to determine the health of an
  /// instance in the virtual machine scale set. The reference will be in the form:
  /// '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/loadBalancers/{loadBalancerName}/probes/{probeName}'.
  final pulumi.Input<ApiEntityReference?>? healthProbe,

  /// specifies the Microsoft.Network API version used when creating networking
  /// resources in the Network Interface Configurations for Virtual Machine Scale Set
  /// with orchestration mode 'Flexible'
  final pulumi.Input<dynamic>? networkApiVersion,

  /// The list of network configurations.
  final pulumi.Input<List<VirtualMachineScaleSetNetworkConfiguration>?>?
  networkInterfaceConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEntityReference,
            Map<String, dynamic>
          >(healthProbe, (value) => value.toMap()),
      'networkApiVersion': ?networkApiVersion,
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
      healthProbe: pulumi.decodeOptionalObjectInput(
        map['healthProbe'],
        ApiEntityReference.fromMap,
      ),
      networkApiVersion: pulumi.decodeOptionalInput(
        map['networkApiVersion'],
        (value) => value,
      ),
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
