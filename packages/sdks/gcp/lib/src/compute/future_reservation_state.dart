// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'future_reservation_aggregate_reservation.dart';
import 'future_reservation_auto_created_reservations_duration.dart';
import 'future_reservation_commitment_info.dart';
import 'future_reservation_params.dart';
import 'future_reservation_share_settings.dart';
import 'future_reservation_specific_sku_properties.dart';
import 'future_reservation_status.dart';
import 'future_reservation_time_window.dart';

/// Input properties used for looking up and filtering FutureReservation resources.
class const FutureReservationState({
  /// Aggregate reservation details for the future reservation.
  /// Structure is documented below.
  final pulumi.Input<FutureReservationAggregateReservation?>?
  aggregateReservation,

  /// Future timestamp when the FR auto-created reservations will be deleted by Compute Engine.
  final pulumi.Input<String?>? autoCreatedReservationsDeleteTime,

  /// Specifies the duration of auto-created reservations. It represents relative time to future reservation startTime when auto-created reservations will be automatically deleted by Compute Engine. Duration time unit is represented as a count of seconds and fractions of seconds at nanosecond resolution.
  /// Structure is documented below.
  final pulumi.Input<FutureReservationAutoCreatedReservationsDuration?>?
  autoCreatedReservationsDuration,

  /// Setting for enabling or disabling automatic deletion for auto-created reservation. If set to true, auto-created reservations will be deleted at Future Reservation's end time (default) or at user's defined timestamp if any of the [autoCreatedReservationsDeleteTime, autoCreatedReservationsDuration] values is specified. For keeping auto-created reservation indefinitely, this value should be set to false.
  final pulumi.Input<bool?>? autoDeleteAutoCreatedReservations,

  /// If not present, then FR will not deliver a new commitment or update an existing commitment.
  /// Structure is documented below.
  final pulumi.Input<FutureReservationCommitmentInfo?>? commitmentInfo,

  /// The creation timestamp for this future reservation in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Type of the deployment requested as part of future reservation.
  /// Possible values are: `DENSE`, `FLEXIBLE`.
  final pulumi.Input<String?>? deploymentType,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// Name of the resource. Provided by the client when the resource is
  /// created. The name must be 1-63 characters long, and comply with
  /// RFC1035. Specifically, the name must be 1-63 characters long and match
  /// the regular expression `a-z?` which means the
  /// first character must be a lowercase letter, and all following
  /// characters must be a dash, lowercase letter, or digit, except the last
  /// character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// Name prefix for the reservations to be created at the time of delivery. The name prefix must comply with RFC1035. Maximum allowed length for name prefix is 20. Automatically created reservations name format will be -date-####.
  final pulumi.Input<String?>? namePrefix,

  /// Additional params passed with the request, but not persisted as part of resource payload
  /// Structure is documented below.
  final pulumi.Input<FutureReservationParams?>? params,

  /// Planning state before being submitted for evaluation
  /// Possible values are: `DRAFT`, `SUBMITTED`.
  final pulumi.Input<String?>? planningStatus,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The reservation mode which determines reservation-termination behavior and expected pricing.
  /// Possible values are: `CALENDAR`, `DEFAULT`.
  final pulumi.Input<String?>? reservationMode,

  /// Name of reservations where the capacity is provisioned at the time of delivery of future reservations. If the reservation with the given name does not exist already, it is created automatically at the time of Approval with INACTIVE state till specified start-time. Either provide the reservationName or a namePrefix.
  final pulumi.Input<String?>? reservationName,

  /// Maintenance information for this reservation
  /// Possible values are: `GROUPED`, `INDEPENDENT`.
  final pulumi.Input<String?>? schedulingType,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final pulumi.Input<String?>? selfLinkWithId,

  /// Settings for sharing the future reservation
  /// Structure is documented below.
  final pulumi.Input<FutureReservationShareSettings?>? shareSettings,

  /// Indicates whether the auto-created reservation can be consumed by VMs with affinity for "any" reservation. If the field is set, then only VMs that target the reservation by name can consume from the delivered reservation.
  final pulumi.Input<bool?>? specificReservationRequired,

  /// Future Reservation configuration to indicate instance properties and total count.
  /// Structure is documented below.
  final pulumi.Input<FutureReservationSpecificSkuProperties?>?
  specificSkuProperties,

  /// [Output only] Status of the Future Reservation
  /// Structure is documented below.
  final pulumi.Input<List<FutureReservationStatus>?>? statuses,

  /// Time window for this Future Reservation.
  /// Structure is documented below.
  final pulumi.Input<FutureReservationTimeWindow?>? timeWindow,

  /// The zone where the future reservation is located.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregateReservation':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationAggregateReservation,
            Map<String, dynamic>
          >(aggregateReservation, (value) => value.toMap()),
      'autoCreatedReservationsDeleteTime': ?autoCreatedReservationsDeleteTime,
      'autoCreatedReservationsDuration':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationAutoCreatedReservationsDuration,
            Map<String, dynamic>
          >(autoCreatedReservationsDuration, (value) => value.toMap()),
      'autoDeleteAutoCreatedReservations': ?autoDeleteAutoCreatedReservations,
      'commitmentInfo':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationCommitmentInfo,
            Map<String, dynamic>
          >(commitmentInfo, (value) => value.toMap()),
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'deploymentType': ?deploymentType,
      'description': ?description,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'planningStatus': ?planningStatus,
      'project': ?project,
      'reservationMode': ?reservationMode,
      'reservationName': ?reservationName,
      'schedulingType': ?schedulingType,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'shareSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationShareSettings,
            Map<String, dynamic>
          >(shareSettings, (value) => value.toMap()),
      'specificReservationRequired': ?specificReservationRequired,
      'specificSkuProperties':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationSpecificSkuProperties,
            Map<String, dynamic>
          >(specificSkuProperties, (value) => value.toMap()),
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<FutureReservationStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  FutureReservationStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeWindow':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationTimeWindow,
            Map<String, dynamic>
          >(timeWindow, (value) => value.toMap()),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregateReservation: pulumi.decodeOptionalObjectInput(
        map['aggregateReservation'],
        FutureReservationAggregateReservation.fromMap,
      ),
      autoCreatedReservationsDeleteTime: pulumi.decodeOptionalInput(
        map['autoCreatedReservationsDeleteTime'],
        pulumi.decodeString,
      ),
      autoCreatedReservationsDuration: pulumi.decodeOptionalObjectInput(
        map['autoCreatedReservationsDuration'],
        FutureReservationAutoCreatedReservationsDuration.fromMap,
      ),
      autoDeleteAutoCreatedReservations: pulumi.decodeOptionalInput(
        map['autoDeleteAutoCreatedReservations'],
        pulumi.decodeBool,
      ),
      commitmentInfo: pulumi.decodeOptionalObjectInput(
        map['commitmentInfo'],
        FutureReservationCommitmentInfo.fromMap,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeOptionalInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        FutureReservationParams.fromMap,
      ),
      planningStatus: pulumi.decodeOptionalInput(
        map['planningStatus'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reservationMode: pulumi.decodeOptionalInput(
        map['reservationMode'],
        pulumi.decodeString,
      ),
      reservationName: pulumi.decodeOptionalInput(
        map['reservationName'],
        pulumi.decodeString,
      ),
      schedulingType: pulumi.decodeOptionalInput(
        map['schedulingType'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      selfLinkWithId: pulumi.decodeOptionalInput(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      shareSettings: pulumi.decodeOptionalObjectInput(
        map['shareSettings'],
        FutureReservationShareSettings.fromMap,
      ),
      specificReservationRequired: pulumi.decodeOptionalInput(
        map['specificReservationRequired'],
        pulumi.decodeBool,
      ),
      specificSkuProperties: pulumi.decodeOptionalObjectInput(
        map['specificSkuProperties'],
        FutureReservationSpecificSkuProperties.fromMap,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, FutureReservationStatus.fromMap),
      ),
      timeWindow: pulumi.decodeOptionalObjectInput(
        map['timeWindow'],
        FutureReservationTimeWindow.fromMap,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
