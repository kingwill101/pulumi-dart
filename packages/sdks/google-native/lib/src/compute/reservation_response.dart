// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_aggregate_reservation_response.dart';
import 'allocation_resource_status_response.dart';
import 'allocation_specific_skureservation_response.dart';
import 'duration_response.dart';
import 'share_settings_response.dart';

/// Represents a reservation resource. A reservation ensures that capacity is held in a specific zone even if the reserved VMs are not running. For more information, read Reserving zonal resources.
class const ReservationResponse({
  /// Reservation for aggregated resources, providing shape flexibility.
  required final pulumi.Input<AllocationAggregateReservationResponse>
  aggregateReservation,

  /// Full or partial URL to a parent commitment. This field displays for reservations that are tied to a commitment.
  required final pulumi.Input<String> commitment,

  /// Creation timestamp in RFC3339 text format.
  required final pulumi.Input<String> creationTimestamp,

  /// Duration time relative to reservation creation when GCE will automatically delete this resource.
  required final pulumi.Input<DurationResponse> deleteAfterDuration,

  /// Absolute time in future when the reservation will be auto-deleted by GCE. Timestamp is represented in RFC3339 text format.
  required final pulumi.Input<String> deleteAtTime,

  /// An optional description of this resource. Provide this property when you create the resource.
  required final pulumi.Input<String> description,

  /// Type of the resource. Always compute#reservations for reservations.
  required final pulumi.Input<String> kind,

  /// The name of the resource, provided by the client when initially creating the resource. The resource name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  required final pulumi.Input<String> name,

  /// Resource policies to be added to this reservation. The key is defined by user, and the value is resource policy url. This is to define placement policy with reservation.
  required final pulumi.Input<Map<String, String>> resourcePolicies,

  /// Status information for Reservation resource.
  required final pulumi.Input<AllocationResourceStatusResponse> resourceStatus,

  /// Reserved for future use.
  required final pulumi.Input<bool> satisfiesPzs,

  /// Server-defined fully-qualified URL for this resource.
  required final pulumi.Input<String> selfLink,

  /// Server-defined URL for this resource with the resource id.
  required final pulumi.Input<String> selfLinkWithId,

  /// Specify share-settings to create a shared reservation. This property is optional. For more information about the syntax and options for this field and its subfields, see the guide for creating a shared reservation.
  required final pulumi.Input<ShareSettingsResponse> shareSettings,

  /// Reservation for instances with specific machine shapes.
  required final pulumi.Input<AllocationSpecificSKUReservationResponse>
  specificReservation,

  /// Indicates whether the reservation can be consumed by VMs with affinity for "any" reservation. If the field is set, then only VMs that target the reservation by name can consume from this reservation.
  required final pulumi.Input<bool> specificReservationRequired,

  /// The status of the reservation.
  required final pulumi.Input<String> status,

  /// Zone in which the reservation resides. A zone must be provided if the reservation is created within a commitment.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregateReservation':
          pulumi.Input.mapInputValue<
            AllocationAggregateReservationResponse,
            Map<String, dynamic>
          >(aggregateReservation, (value) => value.toMap()),
      'commitment': commitment,
      'creationTimestamp': creationTimestamp,
      'deleteAfterDuration':
          pulumi.Input.mapInputValue<DurationResponse, Map<String, dynamic>>(
            deleteAfterDuration,
            (value) => value.toMap(),
          ),
      'deleteAtTime': deleteAtTime,
      'description': description,
      'kind': kind,
      'name': name,
      'resourcePolicies': resourcePolicies,
      'resourceStatus':
          pulumi.Input.mapInputValue<
            AllocationResourceStatusResponse,
            Map<String, dynamic>
          >(resourceStatus, (value) => value.toMap()),
      'satisfiesPzs': satisfiesPzs,
      'selfLink': selfLink,
      'selfLinkWithId': selfLinkWithId,
      'shareSettings':
          pulumi.Input.mapInputValue<
            ShareSettingsResponse,
            Map<String, dynamic>
          >(shareSettings, (value) => value.toMap()),
      'specificReservation':
          pulumi.Input.mapInputValue<
            AllocationSpecificSKUReservationResponse,
            Map<String, dynamic>
          >(specificReservation, (value) => value.toMap()),
      'specificReservationRequired': specificReservationRequired,
      'status': status,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregateReservation: pulumi.decodeObjectInput(
        map['aggregateReservation'],
        AllocationAggregateReservationResponse.fromMap,
      ),
      commitment: pulumi.decodeInput(map['commitment'], pulumi.decodeString),
      creationTimestamp: pulumi.decodeInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deleteAfterDuration: pulumi.decodeObjectInput(
        map['deleteAfterDuration'],
        DurationResponse.fromMap,
      ),
      deleteAtTime: pulumi.decodeInput(
        map['deleteAtTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourcePolicies: pulumi.decodeInput(
        map['resourcePolicies'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceStatus: pulumi.decodeObjectInput(
        map['resourceStatus'],
        AllocationResourceStatusResponse.fromMap,
      ),
      satisfiesPzs: pulumi.decodeInput(map['satisfiesPzs'], pulumi.decodeBool),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeInput(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      shareSettings: pulumi.decodeObjectInput(
        map['shareSettings'],
        ShareSettingsResponse.fromMap,
      ),
      specificReservation: pulumi.decodeObjectInput(
        map['specificReservation'],
        AllocationSpecificSKUReservationResponse.fromMap,
      ),
      specificReservationRequired: pulumi.decodeInput(
        map['specificReservationRequired'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
