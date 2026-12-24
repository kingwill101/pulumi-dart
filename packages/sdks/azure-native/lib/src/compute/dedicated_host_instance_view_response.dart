// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_host_available_capacity_response.dart';
import 'instance_view_status_response.dart';

/// The instance view of a dedicated host.
class const DedicatedHostInstanceViewResponse({
  /// Specifies the unique id of the dedicated physical machine on which the dedicated host resides.
  required final pulumi.Input<String> assetId,

  /// Unutilized capacity of the dedicated host.
  final pulumi.Input<DedicatedHostAvailableCapacityResponse?>?
  availableCapacity,

  /// The resource status information.
  final pulumi.Input<List<InstanceViewStatusResponse>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetId': assetId,
      'availableCapacity':
          ?pulumi.Input.mapOptionalInputValue<
            DedicatedHostAvailableCapacityResponse,
            Map<String, dynamic>
          >(availableCapacity, (value) => value.toMap()),
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceViewStatusResponse>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceViewStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetId: pulumi.decodeInput(map['assetId'], pulumi.decodeString),
      availableCapacity: pulumi.decodeOptionalObjectInput(
        map['availableCapacity'],
        DedicatedHostAvailableCapacityResponse.fromMap,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
    );
  }
}
