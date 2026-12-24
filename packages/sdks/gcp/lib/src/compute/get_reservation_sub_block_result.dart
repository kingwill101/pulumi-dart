// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_reservation_sub_block_health_info.dart';
import 'get_reservation_sub_block_physical_topology.dart';
import 'get_reservation_sub_block_reservation_sub_block_maintenance.dart';

/// Result data returned by getReservationSubBlock.
class const GetReservationSubBlockResult({
  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// Health information for the reservation sub-block. Structure is documented below.
  final List<GetReservationSubBlockHealthInfo>? healthInfos,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The number of instances that are currently in use on this reservation sub-block.
  final int? inUseCount,

  /// Type of the resource. Always `compute#reservationSubBlock` for reservation sub-blocks.
  final String? kind,
  final String? name,

  /// The physical topology of the reservation sub-block. Structure is documented below.
  final List<GetReservationSubBlockPhysicalTopology>? physicalTopologies,
  final String? project,
  final String? reservation,
  final String? reservationBlock,

  /// Maintenance information for this reservation sub-block. Structure is documented below.
  final List<GetReservationSubBlockReservationSubBlockMaintenance>?
  reservationSubBlockMaintenances,

  /// The unique identifier for the resource.
  final String? resourceId,

  /// Server-defined fully-qualified URL for this resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// Status of the reservation sub-block.
  final String? status,

  /// The number of hosts that are allocated in this reservation sub-block.
  final int? subBlockCount,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimestamp': ?creationTimestamp,
      'healthInfos': ?switch (healthInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReservationSubBlockHealthInfo,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'inUseCount': ?inUseCount,
      'kind': ?kind,
      'name': ?name,
      'physicalTopologies': ?switch (physicalTopologies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReservationSubBlockPhysicalTopology,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'reservation': ?reservation,
      'reservationBlock': ?reservationBlock,
      'reservationSubBlockMaintenances':
          ?switch (reservationSubBlockMaintenances) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetReservationSubBlockReservationSubBlockMaintenance,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'resourceId': ?resourceId,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'status': ?status,
      'subBlockCount': ?subBlockCount,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      healthInfos: pulumi.decodeOptional(
        map['healthInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationSubBlockHealthInfo.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inUseCount: pulumi.decodeOptional(map['inUseCount'], pulumi.decodeInt),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      physicalTopologies: pulumi.decodeOptional(
        map['physicalTopologies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationSubBlockPhysicalTopology.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      reservation: pulumi.decodeOptional(
        map['reservation'],
        pulumi.decodeString,
      ),
      reservationBlock: pulumi.decodeOptional(
        map['reservationBlock'],
        pulumi.decodeString,
      ),
      reservationSubBlockMaintenances: pulumi.decodeOptional(
        map['reservationSubBlockMaintenances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationSubBlockReservationSubBlockMaintenance.fromMap,
        ),
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subBlockCount: pulumi.decodeOptional(
        map['subBlockCount'],
        pulumi.decodeInt,
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
