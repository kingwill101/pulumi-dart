// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_reservation_delete_after_duration.dart';
import 'get_reservation_param.dart';
import 'get_reservation_reservation_sharing_policy.dart';
import 'get_reservation_resource_status.dart';
import 'get_reservation_share_setting.dart';
import 'get_reservation_specific_reservation.dart';

/// Result data returned by getReservation.
class const GetReservationResult({
  final List<String>? blockNames,
  final String? commitment,
  final String? creationTimestamp,
  final List<GetReservationDeleteAfterDuration>? deleteAfterDurations,
  final String? deleteAtTime,
  final String? deletionPolicy,
  final String? description,
  final bool? enableEmergentMaintenance,
  final String? id,
  final String? kind,
  final List<String>? linkedCommitments,
  final String? name,
  final List<GetReservationParam>? params,
  final String? project,
  final List<GetReservationReservationSharingPolicy>?
  reservationSharingPolicies,
  final List<GetReservationResourceStatus>? resourceStatuses,
  final bool? satisfiesPzs,
  final String? selfLink,
  final List<GetReservationShareSetting>? shareSettings,
  final bool? specificReservationRequired,
  final List<GetReservationSpecificReservation>? specificReservations,
  final String? status,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockNames': ?blockNames,
      'commitment': ?commitment,
      'creationTimestamp': ?creationTimestamp,
      'deleteAfterDurations': ?switch (deleteAfterDurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReservationDeleteAfterDuration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deleteAtTime': ?deleteAtTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'enableEmergentMaintenance': ?enableEmergentMaintenance,
      'id': ?id,
      'kind': ?kind,
      'linkedCommitments': ?linkedCommitments,
      'name': ?name,
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetReservationParam, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'project': ?project,
      'reservationSharingPolicies': ?switch (reservationSharingPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReservationReservationSharingPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceStatuses': ?switch (resourceStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReservationResourceStatus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'satisfiesPzs': ?satisfiesPzs,
      'selfLink': ?selfLink,
      'shareSettings': ?switch (shareSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReservationShareSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'specificReservationRequired': ?specificReservationRequired,
      'specificReservations': ?switch (specificReservations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReservationSpecificReservation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockNames: pulumi.decodeOptional(
        map['blockNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commitment: pulumi.decodeOptional(map['commitment'], pulumi.decodeString),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deleteAfterDurations: pulumi.decodeOptional(
        map['deleteAfterDurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationDeleteAfterDuration.fromMap,
        ),
      ),
      deleteAtTime: pulumi.decodeOptional(
        map['deleteAtTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enableEmergentMaintenance: pulumi.decodeOptional(
        map['enableEmergentMaintenance'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      linkedCommitments: pulumi.decodeOptional(
        map['linkedCommitments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeObjectList(value, GetReservationParam.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      reservationSharingPolicies: pulumi.decodeOptional(
        map['reservationSharingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationReservationSharingPolicy.fromMap,
        ),
      ),
      resourceStatuses: pulumi.decodeOptional(
        map['resourceStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationResourceStatus.fromMap,
        ),
      ),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      shareSettings: pulumi.decodeOptional(
        map['shareSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetReservationShareSetting.fromMap),
      ),
      specificReservationRequired: pulumi.decodeOptional(
        map['specificReservationRequired'],
        pulumi.decodeBool,
      ),
      specificReservations: pulumi.decodeOptional(
        map['specificReservations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationSpecificReservation.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
