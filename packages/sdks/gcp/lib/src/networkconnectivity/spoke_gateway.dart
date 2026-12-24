// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spoke_gateway_ip_range_reservation.dart';

class const SpokeGateway({
  /// the capacity of the gateway spoke, in Gbps.
  /// Possible values are: `CAPACITY_1_GBPS`, `CAPACITY_10_GBPS`, `CAPACITY_100_GBPS`.
  required final pulumi.Input<String> capacity,

  /// A list of IP ranges that are reserved for this gateway's internal infrastructure.
  /// Structure is documented below.
  required final pulumi.Input<List<SpokeGatewayIpRangeReservation>>
  ipRangeReservations,

  /// (Output)
  /// Set of Cloud Routers that are attached to this NCC-GW
  final pulumi.Input<List<String>?>? routers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': capacity,
      'ipRangeReservations':
          pulumi.Input.mapInputValue<
            List<SpokeGatewayIpRangeReservation>,
            List<Map<String, dynamic>>
          >(
            ipRangeReservations,
            (value) =>
                pulumi.Input.encodeList<
                  SpokeGatewayIpRangeReservation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routers': ?routers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeString),
      ipRangeReservations: pulumi.decodeInput(
        map['ipRangeReservations'],
        (value) => pulumi.decodeObjectList(
          value,
          SpokeGatewayIpRangeReservation.fromMap,
        ),
      ),
      routers: pulumi.decodeOptionalInput(
        map['routers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
