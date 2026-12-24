// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_host_allocatable_vmresponse.dart';

/// Dedicated host unutilized capacity.
class const DedicatedHostAvailableCapacityResponse({
  /// The unutilized capacity of the dedicated host represented in terms of each VM size that is allowed to be deployed to the dedicated host.
  final pulumi.Input<List<DedicatedHostAllocatableVMResponse>?>? allocatableVMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatableVMs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DedicatedHostAllocatableVMResponse>,
            List<Map<String, dynamic>>
          >(
            allocatableVMs,
            (value) =>
                pulumi.Input.encodeList<
                  DedicatedHostAllocatableVMResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatableVMs: pulumi.decodeOptionalInput(
        map['allocatableVMs'],
        (value) => pulumi.decodeObjectList(
          value,
          DedicatedHostAllocatableVMResponse.fromMap,
        ),
      ),
    );
  }
}
