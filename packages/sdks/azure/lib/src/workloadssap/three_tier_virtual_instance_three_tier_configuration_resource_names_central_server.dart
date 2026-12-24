// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'three_tier_virtual_instance_three_tier_configuration_resource_names_central_server_load_balancer.dart';
import 'three_tier_virtual_instance_three_tier_configuration_resource_names_central_server_virtual_machine.dart';

class const ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServer({
  /// The full name for the availability set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? availabilitySetName,

  /// A `loadBalancer` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServerLoadBalancer?
  >?
  loadBalancer,

  /// One or more `virtualMachine` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    List<
      ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServerVirtualMachine
    >?
  >?
  virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySetName': ?availabilitySetName,
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServerLoadBalancer,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'virtualMachines':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServerVirtualMachine
            >,
            List<Map<String, dynamic>>
          >(
            virtualMachines,
            (value) =>
                pulumi.Input.encodeList<
                  ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServerVirtualMachine,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySetName: pulumi.decodeOptionalInput(
        map['availabilitySetName'],
        pulumi.decodeString,
      ),
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServerLoadBalancer
            .fromMap,
      ),
      virtualMachines: pulumi.decodeOptionalInput(
        map['virtualMachines'],
        (value) => pulumi.decodeObjectList(
          value,
          ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesCentralServerVirtualMachine
              .fromMap,
        ),
      ),
    );
  }
}
