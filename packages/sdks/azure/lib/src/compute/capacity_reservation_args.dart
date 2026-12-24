// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_reservation_sku.dart';

/// {@template pulumi_compute_capacity_reservation_capacity_reservation_args_doc}
/// The set of arguments for CapacityReservation.
/// {@endtemplate}
/// {@macro pulumi_compute_capacity_reservation_capacity_reservation_args_doc}
class const CapacityReservationArgs({
  /// The ID of the Capacity Reservation Group where the Capacity Reservation exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> capacityReservationGroupId,

  /// Specifies the name of this Capacity Reservation. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `sku` block as defined below.
  required final pulumi.Input<CapacityReservationSku> sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Availability Zone for this Capacity Reservation. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationGroupId': capacityReservationGroupId,
      'name': ?name,
      'sku':
          pulumi.Input.mapInputValue<
            CapacityReservationSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationGroupId: pulumi.decodeInput(
        map['capacityReservationGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sku: pulumi.decodeObjectInput(map['sku'], CapacityReservationSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
