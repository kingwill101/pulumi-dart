// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_reservation_block_health_info.dart';
import 'get_reservation_block_physical_topology.dart';
import 'get_reservation_block_reservation_maintenance.dart';

/// Result data returned by getReservationBlock.
class const GetReservationBlockResult({
  /// The number of resources that are allocated in this reservation block.
  final int? blockCount,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// Health information for the reservation block. Structure is documented below.
  final List<GetReservationBlockHealthInfo>? healthInfos,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The number of instances that are currently in use on this reservation block.
  final int? inUseCount,

  /// Type of the resource. Always `compute#reservationBlock` for reservation blocks.
  final String? kind,
  final String? name,

  /// The physical topology of the reservation block. Structure is documented below.
  final List<GetReservationBlockPhysicalTopology>? physicalTopologies,
  final String? project,
  final String? reservation,

  /// Maintenance information for this reservation block. Structure is documented below.
  final List<GetReservationBlockReservationMaintenance>?
  reservationMaintenances,

  /// The number of reservation sub-blocks associated with this reservation block.
  final int? reservationSubBlockCount,

  /// The number of in-use reservation sub-blocks associated with this reservation block.
  final int? reservationSubBlockInUseCount,

  /// The unique identifier for the resource.
  final String? resourceId,

  /// Server-defined fully-qualified URL for this resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// Status of the reservation block.
  final String? status,

  /// A List of all block sub-block names in the parent block.
  final List<String>? subBlockNames,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockCount': ?blockCount,
      'creationTimestamp': ?creationTimestamp,
      'healthInfos': ?switch (healthInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReservationBlockHealthInfo,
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
            GetReservationBlockPhysicalTopology,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'reservation': ?reservation,
      'reservationMaintenances': ?switch (reservationMaintenances) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReservationBlockReservationMaintenance,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'reservationSubBlockCount': ?reservationSubBlockCount,
      'reservationSubBlockInUseCount': ?reservationSubBlockInUseCount,
      'resourceId': ?resourceId,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'status': ?status,
      'subBlockNames': ?subBlockNames,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockCount: pulumi.decodeOptional(map['blockCount'], pulumi.decodeInt),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      healthInfos: pulumi.decodeOptional(
        map['healthInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationBlockHealthInfo.fromMap,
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
          GetReservationBlockPhysicalTopology.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      reservation: pulumi.decodeOptional(
        map['reservation'],
        pulumi.decodeString,
      ),
      reservationMaintenances: pulumi.decodeOptional(
        map['reservationMaintenances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationBlockReservationMaintenance.fromMap,
        ),
      ),
      reservationSubBlockCount: pulumi.decodeOptional(
        map['reservationSubBlockCount'],
        pulumi.decodeInt,
      ),
      reservationSubBlockInUseCount: pulumi.decodeOptional(
        map['reservationSubBlockInUseCount'],
        pulumi.decodeInt,
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subBlockNames: pulumi.decodeOptional(
        map['subBlockNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
