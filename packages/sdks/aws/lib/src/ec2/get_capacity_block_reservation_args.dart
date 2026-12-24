// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_capacity_block_reservation_filter.dart';

/// {@template pulumi_ec2_get_capacity_block_reservation_get_capacity_block_reservation_args_doc}
/// Arguments for getCapacityBlockReservation.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_capacity_block_reservation_get_capacity_block_reservation_args_doc}
class const GetCapacityBlockReservationArgs({
  /// Configuration block(s) for filtering. Detailed below.
  final pulumi.Input<List<GetCapacityBlockReservationFilter>?>? filters,

  /// ID of the Capacity Block reservation to retrieve.
  final pulumi.Input<String?>? id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetCapacityBlockReservationFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetCapacityBlockReservationFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCapacityBlockReservationFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
