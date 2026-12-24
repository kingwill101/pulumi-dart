// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_capacity_reservation_args_doc}
/// Arguments for getCapacityReservation.
/// {@endtemplate}
/// {@macro pulumi_compute_get_capacity_reservation_args_doc}
class const GetCapacityReservationArgs({
  /// The name of the capacity reservation group.
  required final pulumi.Input<String> capacityReservationGroupName,

  /// The name of the capacity reservation.
  required final pulumi.Input<String> capacityReservationName,

  /// The expand expression to apply on the operation. 'InstanceView' retrieves a snapshot of the runtime properties of the capacity reservation that is managed by the platform and can change outside of control plane operations.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationGroupName': capacityReservationGroupName,
      'capacityReservationName': capacityReservationName,
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationGroupName: pulumi.decodeInput(
        map['capacityReservationGroupName'],
        pulumi.decodeString,
      ),
      capacityReservationName: pulumi.decodeInput(
        map['capacityReservationName'],
        pulumi.decodeString,
      ),
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
