// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_host_available_capacity_available_instance_capacity.dart';

class const GetDedicatedHostAvailableCapacity({
  /// The number of instances that can be launched onto the Dedicated Host for each instance size supported. See `availableInstanceCapacity` below.
  required final pulumi.Input<
    List<GetDedicatedHostAvailableCapacityAvailableInstanceCapacity>
  >
  availableInstanceCapacities,

  /// The number of vCPUs available for launching instances onto the Dedicated Host.
  required final pulumi.Input<int> availableVcpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableInstanceCapacities':
          pulumi.Input.mapInputValue<
            List<GetDedicatedHostAvailableCapacityAvailableInstanceCapacity>,
            List<Map<String, dynamic>>
          >(
            availableInstanceCapacities,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedHostAvailableCapacityAvailableInstanceCapacity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availableVcpus': availableVcpus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableInstanceCapacities: pulumi.decodeInput(
        map['availableInstanceCapacities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedHostAvailableCapacityAvailableInstanceCapacity.fromMap,
        ),
      ),
      availableVcpus: pulumi.decodeInput(
        map['availableVcpus'],
        pulumi.decodeInt,
      ),
    );
  }
}
