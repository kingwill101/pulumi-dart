// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response_compute_beta.dart';
import 'future_reservation_specific_skuproperties_response_compute_beta.dart';
import 'future_reservation_status_response_compute_beta.dart';
import 'future_reservation_time_window_response_compute_beta.dart';
import 'share_settings_response_compute_beta.dart';

/// Result data returned by getFutureReservation.
class const GetFutureReservationComputeBetaResult({
  /// Future timestamp when the FR auto-created reservations will be deleted by GCE. Format of this field must be a valid href="https://www.ietf.org/rfc/rfc3339.txt"&gt;RFC3339 value.
  final String? autoCreatedReservationsDeleteTime,

  /// Specifies the duration of auto-created reservations. It represents relative time to future reservation start_time when auto-created reservations will be automatically deleted by GCE. Duration time unit is represented as a count of seconds and fractions of seconds at nanosecond resolution.
  final DurationResponseComputeBeta? autoCreatedReservationsDuration,

  /// Setting for enabling or disabling automatic deletion for auto-created reservation. If set to true, auto-created reservations will be deleted at Future Reservation's end time (default) or at user's defined timestamp if any of the [auto_created_reservations_delete_time, auto_created_reservations_duration] values is specified. For keeping auto-created reservation indefinitely, this value should be set to false.
  final bool? autoDeleteAutoCreatedReservations,

  /// The creation timestamp for this future reservation in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the future reservation.
  final String? description,

  /// Type of the resource. Always compute#futureReservation for future reservations.
  final String? kind,

  /// The name of the resource, provided by the client when initially creating the resource. The resource name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// Name prefix for the reservations to be created at the time of delivery. The name prefix must comply with RFC1035. Maximum allowed length for name prefix is 20. Automatically created reservations name format will be -date-####.
  final String? namePrefix,

  /// Planning state before being submitted for evaluation
  final String? planningStatus,

  /// Server-defined fully-qualified URL for this resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// List of Projects/Folders to share with.
  final ShareSettingsResponseComputeBeta? shareSettings,

  /// Future Reservation configuration to indicate instance properties and total count.
  final FutureReservationSpecificSKUPropertiesResponseComputeBeta?
  specificSkuProperties,

  /// [Output only] Status of the Future Reservation
  final FutureReservationStatusResponseComputeBeta? status,

  /// Time window for this Future Reservation.
  final FutureReservationTimeWindowResponseComputeBeta? timeWindow,

  /// URL of the Zone where this future reservation resides.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoCreatedReservationsDeleteTime': ?autoCreatedReservationsDeleteTime,
      'autoCreatedReservationsDuration': ?autoCreatedReservationsDuration
          ?.toMap(),
      'autoDeleteAutoCreatedReservations': ?autoDeleteAutoCreatedReservations,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'kind': ?kind,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'planningStatus': ?planningStatus,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'shareSettings': ?shareSettings?.toMap(),
      'specificSkuProperties': ?specificSkuProperties?.toMap(),
      'status': ?status?.toMap(),
      'timeWindow': ?timeWindow?.toMap(),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoCreatedReservationsDeleteTime: pulumi.decodeOptional(
        map['autoCreatedReservationsDeleteTime'],
        pulumi.decodeString,
      ),
      autoCreatedReservationsDuration: pulumi.decodeNullableObject(
        map['autoCreatedReservationsDuration'],
        DurationResponseComputeBeta.fromMap,
      ),
      autoDeleteAutoCreatedReservations: pulumi.decodeOptional(
        map['autoDeleteAutoCreatedReservations'],
        pulumi.decodeBool,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptional(map['namePrefix'], pulumi.decodeString),
      planningStatus: pulumi.decodeOptional(
        map['planningStatus'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      shareSettings: pulumi.decodeNullableObject(
        map['shareSettings'],
        ShareSettingsResponseComputeBeta.fromMap,
      ),
      specificSkuProperties: pulumi.decodeNullableObject(
        map['specificSkuProperties'],
        FutureReservationSpecificSKUPropertiesResponseComputeBeta.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        FutureReservationStatusResponseComputeBeta.fromMap,
      ),
      timeWindow: pulumi.decodeNullableObject(
        map['timeWindow'],
        FutureReservationTimeWindowResponseComputeBeta.fromMap,
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
