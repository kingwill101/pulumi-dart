// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reservation_delete_after_duration.dart';
import 'reservation_params.dart';
import 'reservation_reservation_sharing_policy.dart';
import 'reservation_resource_status.dart';
import 'reservation_share_settings.dart';
import 'reservation_specific_reservation.dart';

/// Input properties used for looking up and filtering Reservation resources.
class const ReservationState({
  /// List of all reservation block names in the parent reservation.
  final pulumi.Input<List<String>?>? blockNames,

  /// Full or partial URL to a parent commitment. This field displays for
  /// reservations that are tied to a commitment.
  final pulumi.Input<String?>? commitment,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Duration after which the reservation will be auto-deleted by Compute Engine. Cannot be used with delete_at_time.
  /// Structure is documented below.
  final pulumi.Input<ReservationDeleteAfterDuration?>? deleteAfterDuration,

  /// Absolute time in future when the reservation will be auto-deleted by Compute Engine. Timestamp is represented in RFC3339 text format.
  /// Cannot be used with delete_after_duration.
  final pulumi.Input<String?>? deleteAtTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// (Optional, Beta)
  /// Indicates if this group of VMs have emergent maintenance enabled.
  final pulumi.Input<bool?>? enableEmergentMaintenance,

  /// Type of the resource. Always compute#reservations for reservations.
  final pulumi.Input<String?>? kind,

  /// Full or partial URL to parent commitments. This field displays for reservations that are tied to multiple commitments.
  final pulumi.Input<List<String>?>? linkedCommitments,

  /// Name of the resource. Provided by the client when the resource is
  /// created. The name must be 1-63 characters long, and comply with
  /// RFC1035. Specifically, the name must be 1-63 characters long and match
  /// the regular expression `a-z?` which means the
  /// first character must be a lowercase letter, and all following
  /// characters must be a dash, lowercase letter, or digit, except the last
  /// character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// Additional params passed with the request, but not persisted as part of resource payload
  /// Structure is documented below.
  final pulumi.Input<ReservationParams?>? params,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Sharing policy for reservations with Google Cloud managed services.
  /// Structure is documented below.
  final pulumi.Input<ReservationReservationSharingPolicy?>?
  reservationSharingPolicy,

  /// Status information for Reservation resource.
  /// Structure is documented below.
  final pulumi.Input<List<ReservationResourceStatus>?>? resourceStatuses,

  /// Reserved for future use.
  final pulumi.Input<bool?>? satisfiesPzs,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// The share setting for reservations.
  /// Structure is documented below.
  final pulumi.Input<ReservationShareSettings?>? shareSettings,

  /// Reservation for instances with specific machine shapes.
  /// Structure is documented below.
  final pulumi.Input<ReservationSpecificReservation?>? specificReservation,

  /// When set to true, only VMs that target this reservation by name can
  /// consume this reservation. Otherwise, it can be consumed by VMs with
  /// affinity for any reservation. Defaults to false.
  final pulumi.Input<bool?>? specificReservationRequired,

  /// The status of the reservation.
  final pulumi.Input<String?>? status,

  /// The zone where the reservation is made.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockNames': ?blockNames,
      'commitment': ?commitment,
      'creationTimestamp': ?creationTimestamp,
      'deleteAfterDuration':
          ?pulumi.Input.mapOptionalInputValue<
            ReservationDeleteAfterDuration,
            Map<String, dynamic>
          >(deleteAfterDuration, (value) => value.toMap()),
      'deleteAtTime': ?deleteAtTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'enableEmergentMaintenance': ?enableEmergentMaintenance,
      'kind': ?kind,
      'linkedCommitments': ?linkedCommitments,
      'name': ?name,
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            ReservationParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'project': ?project,
      'reservationSharingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ReservationReservationSharingPolicy,
            Map<String, dynamic>
          >(reservationSharingPolicy, (value) => value.toMap()),
      'resourceStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReservationResourceStatus>,
            List<Map<String, dynamic>>
          >(
            resourceStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  ReservationResourceStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'satisfiesPzs': ?satisfiesPzs,
      'selfLink': ?selfLink,
      'shareSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ReservationShareSettings,
            Map<String, dynamic>
          >(shareSettings, (value) => value.toMap()),
      'specificReservation':
          ?pulumi.Input.mapOptionalInputValue<
            ReservationSpecificReservation,
            Map<String, dynamic>
          >(specificReservation, (value) => value.toMap()),
      'specificReservationRequired': ?specificReservationRequired,
      'status': ?status,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockNames: pulumi.decodeOptionalInput(
        map['blockNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commitment: pulumi.decodeOptionalInput(
        map['commitment'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deleteAfterDuration: pulumi.decodeOptionalObjectInput(
        map['deleteAfterDuration'],
        ReservationDeleteAfterDuration.fromMap,
      ),
      deleteAtTime: pulumi.decodeOptionalInput(
        map['deleteAtTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableEmergentMaintenance: pulumi.decodeOptionalInput(
        map['enableEmergentMaintenance'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      linkedCommitments: pulumi.decodeOptionalInput(
        map['linkedCommitments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        ReservationParams.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reservationSharingPolicy: pulumi.decodeOptionalObjectInput(
        map['reservationSharingPolicy'],
        ReservationReservationSharingPolicy.fromMap,
      ),
      resourceStatuses: pulumi.decodeOptionalInput(
        map['resourceStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, ReservationResourceStatus.fromMap),
      ),
      satisfiesPzs: pulumi.decodeOptionalInput(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      shareSettings: pulumi.decodeOptionalObjectInput(
        map['shareSettings'],
        ReservationShareSettings.fromMap,
      ),
      specificReservation: pulumi.decodeOptionalObjectInput(
        map['specificReservation'],
        ReservationSpecificReservation.fromMap,
      ),
      specificReservationRequired: pulumi.decodeOptionalInput(
        map['specificReservationRequired'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
