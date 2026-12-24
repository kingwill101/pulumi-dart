// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale.dart';
import 'reservation_edition.dart';

/// {@template pulumi_bigqueryreservation_v1_reservation_args_doc}
/// The set of arguments for Reservation.
/// {@endtemplate}
/// {@macro pulumi_bigqueryreservation_v1_reservation_args_doc}
class const ReservationArgs({
  /// The configuration parameters for the auto scaling feature.
  final pulumi.Input<Autoscale?>? autoscale,

  /// Job concurrency target which sets a soft upper bound on the number of jobs that can run concurrently in this reservation. This is a soft target due to asynchronous nature of the system and various optimizations for small queries. Default value is 0 which means that concurrency target will be automatically computed by the system. NOTE: this field is exposed as `target_job_concurrency` in the Information Schema, DDL and BQ CLI.
  final pulumi.Input<String?>? concurrency,

  /// Edition of the reservation.
  final pulumi.Input<ReservationEdition?>? edition,

  /// If false, any query or pipeline job using this reservation will use idle slots from other reservations within the same admin project. If true, a query or pipeline job using this reservation will execute with the slot capacity specified in the slot_capacity field at most.
  final pulumi.Input<bool?>? ignoreIdleSlots,
  final pulumi.Input<String?>? location,

  /// Applicable only for reservations located within one of the BigQuery multi-regions (US or EU). If set to true, this reservation is placed in the organization's secondary region which is designated for disaster recovery purposes. If false, this reservation is placed in the organization's default region. NOTE: this is a preview feature. Project must be allow-listed in order to set this field.
  final pulumi.Input<bool?>? multiRegionAuxiliary,

  /// The resource name of the reservation, e.g., `projects/*/locations/*/reservations/team1-prod`. The reservation_id must only contain lower case alphanumeric characters or dashes. It must start with a letter and must not end with a dash. Its maximum length is 64 characters.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The reservation ID. It must only contain lower case alphanumeric characters or dashes. It must start with a letter and must not end with a dash. Its maximum length is 64 characters.
  final pulumi.Input<String?>? reservationId,

  /// Baseline slots available to this reservation. A slot is a unit of computational power in BigQuery, and serves as the unit of parallelism. Queries using this reservation might use more slots during runtime if ignore_idle_slots is set to false, or autoscaling is enabled. If edition is EDITION_UNSPECIFIED and total slot_capacity of the reservation and its siblings exceeds the total slot_count of all capacity commitments, the request will fail with `google.rpc.Code.RESOURCE_EXHAUSTED`. If edition is any value but EDITION_UNSPECIFIED, then the above requirement is not needed. The total slot_capacity of the reservation and its siblings may exceed the total slot_count of capacity commitments. In that case, the exceeding slots will be charged with the autoscale SKU. You can increase the number of baseline slots in a reservation every few minutes. If you want to decrease your baseline slots, you are limited to once an hour if you have recently changed your baseline slot capacity and your baseline slots exceed your committed slots. Otherwise, you can decrease your baseline slots every few minutes.
  final pulumi.Input<String?>? slotCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscale':
          ?pulumi.Input.mapOptionalInputValue<Autoscale, Map<String, dynamic>>(
            autoscale,
            (value) => value.toMap(),
          ),
      'concurrency': ?concurrency,
      'edition':
          ?pulumi.Input.mapOptionalInputValue<ReservationEdition, String>(
            edition,
            (value) => value.wireValue,
          ),
      'ignoreIdleSlots': ?ignoreIdleSlots,
      'location': ?location,
      'multiRegionAuxiliary': ?multiRegionAuxiliary,
      'name': ?name,
      'project': ?project,
      'reservationId': ?reservationId,
      'slotCapacity': ?slotCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscale: pulumi.decodeOptionalObjectInput(
        map['autoscale'],
        Autoscale.fromMap,
      ),
      concurrency: pulumi.decodeOptionalInput(
        map['concurrency'],
        pulumi.decodeString,
      ),
      edition: pulumi.decodeEnumOptionalInput(
        map['edition'],
        ReservationEdition.fromValue,
      ),
      ignoreIdleSlots: pulumi.decodeOptionalInput(
        map['ignoreIdleSlots'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      multiRegionAuxiliary: pulumi.decodeOptionalInput(
        map['multiRegionAuxiliary'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reservationId: pulumi.decodeOptionalInput(
        map['reservationId'],
        pulumi.decodeString,
      ),
      slotCapacity: pulumi.decodeOptionalInput(
        map['slotCapacity'],
        pulumi.decodeString,
      ),
    );
  }
}
