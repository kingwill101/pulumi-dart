// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_availability_group_listener_load_balancer_configuration.dart';
import 'virtual_machine_availability_group_listener_multi_subnet_ip_configuration.dart';
import 'virtual_machine_availability_group_listener_replica.dart';

/// {@template pulumi_mssql_virtual_machine_availability_group_listener_virtual_machine_availability_group_listener_args_doc}
/// The set of arguments for VirtualMachineAvailabilityGroupListener.
/// {@endtemplate}
/// {@macro pulumi_mssql_virtual_machine_availability_group_listener_virtual_machine_availability_group_listener_args_doc}
class const VirtualMachineAvailabilityGroupListenerArgs({
  /// The name of the Availability Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? availabilityGroupName,

  /// A `loadBalancerConfiguration` block as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Either one of `loadBalancerConfiguration` or `multiSubnetIpConfiguration` must be specified.
  final pulumi.Input<
    VirtualMachineAvailabilityGroupListenerLoadBalancerConfiguration?
  >?
  loadBalancerConfiguration,

  /// One or more `multiSubnetIpConfiguration` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    List<VirtualMachineAvailabilityGroupListenerMultiSubnetIpConfiguration>?
  >?
  multiSubnetIpConfigurations,

  /// The name which should be used for the Microsoft SQL Virtual Machine Availability Group Listener. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The port of the listener. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? port,

  /// One or more `replica` blocks as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    List<VirtualMachineAvailabilityGroupListenerReplica>
  >
  replicas,

  /// The ID of the SQL Virtual Machine Group to create the listener. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sqlVirtualMachineGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityGroupName': ?availabilityGroupName,
      'loadBalancerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineAvailabilityGroupListenerLoadBalancerConfiguration,
            Map<String, dynamic>
          >(loadBalancerConfiguration, (value) => value.toMap()),
      'multiSubnetIpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              VirtualMachineAvailabilityGroupListenerMultiSubnetIpConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            multiSubnetIpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineAvailabilityGroupListenerMultiSubnetIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'port': ?port,
      'replicas':
          pulumi.Input.mapInputValue<
            List<VirtualMachineAvailabilityGroupListenerReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineAvailabilityGroupListenerReplica,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sqlVirtualMachineGroupId': sqlVirtualMachineGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityGroupName: pulumi.decodeOptionalInput(
        map['availabilityGroupName'],
        pulumi.decodeString,
      ),
      loadBalancerConfiguration: pulumi.decodeOptionalObjectInput(
        map['loadBalancerConfiguration'],
        VirtualMachineAvailabilityGroupListenerLoadBalancerConfiguration
            .fromMap,
      ),
      multiSubnetIpConfigurations: pulumi.decodeOptionalInput(
        map['multiSubnetIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineAvailabilityGroupListenerMultiSubnetIpConfiguration
              .fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      replicas: pulumi.decodeInput(
        map['replicas'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineAvailabilityGroupListenerReplica.fromMap,
        ),
      ),
      sqlVirtualMachineGroupId: pulumi.decodeInput(
        map['sqlVirtualMachineGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
