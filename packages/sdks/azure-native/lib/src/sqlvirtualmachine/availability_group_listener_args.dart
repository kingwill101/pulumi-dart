// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ag_configuration.dart';
import 'load_balancer_configuration.dart';
import 'multi_subnet_ip_configuration.dart';

/// {@template pulumi_sqlvirtualmachine_availability_group_listener_args_doc}
/// The set of arguments for AvailabilityGroupListener.
/// {@endtemplate}
/// {@macro pulumi_sqlvirtualmachine_availability_group_listener_args_doc}
class const AvailabilityGroupListenerArgs({
  /// Availability Group configuration.
  final pulumi.Input<AgConfiguration?>? availabilityGroupConfiguration,

  /// Name of the availability group listener.
  final pulumi.Input<String?>? availabilityGroupListenerName,

  /// Name of the availability group.
  final pulumi.Input<String?>? availabilityGroupName,

  /// Create a default availability group if it does not exist.
  final pulumi.Input<bool?>? createDefaultAvailabilityGroupIfNotExist,

  /// List of load balancer configurations for an availability group listener.
  final pulumi.Input<List<LoadBalancerConfiguration>?>?
  loadBalancerConfigurations,

  /// List of multi subnet IP configurations for an AG listener.
  final pulumi.Input<List<MultiSubnetIpConfiguration>?>?
  multiSubnetIpConfigurations,

  /// Listener port.
  final pulumi.Input<int?>? port,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the SQL virtual machine group.
  required final pulumi.Input<String> sqlVirtualMachineGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgConfiguration,
            Map<String, dynamic>
          >(availabilityGroupConfiguration, (value) => value.toMap()),
      'availabilityGroupListenerName': ?availabilityGroupListenerName,
      'availabilityGroupName': ?availabilityGroupName,
      'createDefaultAvailabilityGroupIfNotExist':
          ?createDefaultAvailabilityGroupIfNotExist,
      'loadBalancerConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerConfiguration>,
            List<Map<String, dynamic>>
          >(
            loadBalancerConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'multiSubnetIpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultiSubnetIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            multiSubnetIpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  MultiSubnetIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'port': ?port,
      'resourceGroupName': resourceGroupName,
      'sqlVirtualMachineGroupName': sqlVirtualMachineGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['availabilityGroupConfiguration'],
        AgConfiguration.fromMap,
      ),
      availabilityGroupListenerName: pulumi.decodeOptionalInput(
        map['availabilityGroupListenerName'],
        pulumi.decodeString,
      ),
      availabilityGroupName: pulumi.decodeOptionalInput(
        map['availabilityGroupName'],
        pulumi.decodeString,
      ),
      createDefaultAvailabilityGroupIfNotExist: pulumi.decodeOptionalInput(
        map['createDefaultAvailabilityGroupIfNotExist'],
        pulumi.decodeBool,
      ),
      loadBalancerConfigurations: pulumi.decodeOptionalInput(
        map['loadBalancerConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, LoadBalancerConfiguration.fromMap),
      ),
      multiSubnetIpConfigurations: pulumi.decodeOptionalInput(
        map['multiSubnetIpConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, MultiSubnetIpConfiguration.fromMap),
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlVirtualMachineGroupName: pulumi.decodeInput(
        map['sqlVirtualMachineGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
