// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference_response.dart';
import 'virtual_machine_scale_set_network_configuration_response.dart';

/// Describes a virtual machine scale set network profile.
class const VirtualMachineScaleSetNetworkProfileResponse({
  /// A reference to a load balancer probe used to determine the health of an
  /// instance in the virtual machine scale set. The reference will be in the form:
  /// '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/loadBalancers/{loadBalancerName}/probes/{probeName}'.
  final pulumi.Input<ApiEntityReferenceResponse?>? healthProbe,

  /// specifies the Microsoft.Network API version used when creating networking
  /// resources in the Network Interface Configurations for Virtual Machine Scale Set
  /// with orchestration mode 'Flexible'
  final pulumi.Input<String?>? networkApiVersion,

  /// The list of network configurations.
  final pulumi.Input<List<VirtualMachineScaleSetNetworkConfigurationResponse>?>?
  networkInterfaceConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEntityReferenceResponse,
            Map<String, dynamic>
          >(healthProbe, (value) => value.toMap()),
      'networkApiVersion': ?networkApiVersion,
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
      healthProbe: pulumi.decodeOptionalObjectInput(
        map['healthProbe'],
        ApiEntityReferenceResponse.fromMap,
      ),
      networkApiVersion: pulumi.decodeOptionalInput(
        map['networkApiVersion'],
        pulumi.decodeString,
      ),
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
