// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_aggregate_reservation_response.dart';
import 'allocation_resource_status_response.dart';
import 'allocation_specific_skureservation_response.dart';
import 'duration_response.dart';
import 'share_settings_response.dart';

/// Result data returned by getReservation.
class const GetReservationResult({
  /// Reservation for aggregated resources, providing shape flexibility.
  final AllocationAggregateReservationResponse? aggregateReservation,

  /// Full or partial URL to a parent commitment. This field displays for reservations that are tied to a commitment.
  final String? commitment,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// Duration time relative to reservation creation when GCE will automatically delete this resource.
  final DurationResponse? deleteAfterDuration,

  /// Absolute time in future when the reservation will be auto-deleted by GCE. Timestamp is represented in RFC3339 text format.
  final String? deleteAtTime,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// Type of the resource. Always compute#reservations for reservations.
  final String? kind,

  /// The name of the resource, provided by the client when initially creating the resource. The resource name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// Resource policies to be added to this reservation. The key is defined by user, and the value is resource policy url. This is to define placement policy with reservation.
  final Map<String, String>? resourcePolicies,

  /// Status information for Reservation resource.
  final AllocationResourceStatusResponse? resourceStatus,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// Server-defined fully-qualified URL for this resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// Specify share-settings to create a shared reservation. This property is optional. For more information about the syntax and options for this field and its subfields, see the guide for creating a shared reservation.
  final ShareSettingsResponse? shareSettings,

  /// Reservation for instances with specific machine shapes.
  final AllocationSpecificSKUReservationResponse? specificReservation,

  /// Indicates whether the reservation can be consumed by VMs with affinity for "any" reservation. If the field is set, then only VMs that target the reservation by name can consume from this reservation.
  final bool? specificReservationRequired,

  /// The status of the reservation.
  final String? status,

  /// Zone in which the reservation resides. A zone must be provided if the reservation is created within a commitment.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregateReservation': ?aggregateReservation?.toMap(),
      'commitment': ?commitment,
      'creationTimestamp': ?creationTimestamp,
      'deleteAfterDuration': ?deleteAfterDuration?.toMap(),
      'deleteAtTime': ?deleteAtTime,
      'description': ?description,
      'kind': ?kind,
      'name': ?name,
      'resourcePolicies': ?resourcePolicies,
      'resourceStatus': ?resourceStatus?.toMap(),
      'satisfiesPzs': ?satisfiesPzs,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'shareSettings': ?shareSettings?.toMap(),
      'specificReservation': ?specificReservation?.toMap(),
      'specificReservationRequired': ?specificReservationRequired,
      'status': ?status,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregateReservation: pulumi.decodeNullableObject(
        map['aggregateReservation'],
        AllocationAggregateReservationResponse.fromMap,
      ),
      commitment: pulumi.decodeOptional(map['commitment'], pulumi.decodeString),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deleteAfterDuration: pulumi.decodeNullableObject(
        map['deleteAfterDuration'],
        DurationResponse.fromMap,
      ),
      deleteAtTime: pulumi.decodeOptional(
        map['deleteAtTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourcePolicies: pulumi.decodeOptional(
        map['resourcePolicies'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceStatus: pulumi.decodeNullableObject(
        map['resourceStatus'],
        AllocationResourceStatusResponse.fromMap,
      ),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      shareSettings: pulumi.decodeNullableObject(
        map['shareSettings'],
        ShareSettingsResponse.fromMap,
      ),
      specificReservation: pulumi.decodeNullableObject(
        map['specificReservation'],
        AllocationSpecificSKUReservationResponse.fromMap,
      ),
      specificReservationRequired: pulumi.decodeOptional(
        map['specificReservationRequired'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
