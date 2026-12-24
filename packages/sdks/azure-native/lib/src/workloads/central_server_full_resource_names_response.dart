// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_resource_names_response.dart';
import 'virtual_machine_resource_names_response.dart';

/// The full resource names object for central server layer resources.
class const CentralServerFullResourceNamesResponse({
  /// The full name for availability set. In case name is not provided, it will be defaulted to {SID}-ASCS-AvSet.
  final pulumi.Input<String?>? availabilitySetName,

  /// The resource names object for load balancer and related resources.
  final pulumi.Input<LoadBalancerResourceNamesResponse?>? loadBalancer,

  /// The list of names for all ASCS virtual machines to be deployed. The number of entries in this list should be equal to the number VMs to be created for ASCS layer. At maximum, there can be two virtual machines at this layer: ASCS and ERS.
  final pulumi.Input<List<VirtualMachineResourceNamesResponse>?>?
  virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySetName': ?availabilitySetName,
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerResourceNamesResponse,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'virtualMachines':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineResourceNamesResponse>,
            List<Map<String, dynamic>>
          >(
            virtualMachines,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineResourceNamesResponse,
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
        LoadBalancerResourceNamesResponse.fromMap,
      ),
      virtualMachines: pulumi.decodeOptionalInput(
        map['virtualMachines'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineResourceNamesResponse.fromMap,
        ),
      ),
    );
  }
}
