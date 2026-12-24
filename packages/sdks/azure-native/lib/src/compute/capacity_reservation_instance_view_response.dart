// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_reservation_utilization_response.dart';
import 'instance_view_status_response.dart';

/// The instance view of a capacity reservation that provides as snapshot of the runtime properties of the capacity reservation that is managed by the platform and can change outside of control plane operations.
class const CapacityReservationInstanceViewResponse({
  /// The resource status information.
  final pulumi.Input<List<InstanceViewStatusResponse>?>? statuses,

  /// Unutilized capacity of the capacity reservation.
  final pulumi.Input<CapacityReservationUtilizationResponse?>? utilizationInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'utilizationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityReservationUtilizationResponse,
            Map<String, dynamic>
          >(utilizationInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
      utilizationInfo: pulumi.decodeOptionalObjectInput(
        map['utilizationInfo'],
        CapacityReservationUtilizationResponse.fromMap,
      ),
    );
  }
}
