// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_specific_skureservation_compute_v1.dart';
import 'share_settings_compute_v1.dart';

/// Represents a reservation resource. A reservation ensures that capacity is held in a specific zone even if the reserved VMs are not running. For more information, read Reserving zonal resources.
class const ReservationComputeV1({
  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// The name of the resource, provided by the client when initially creating the resource. The resource name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// Resource policies to be added to this reservation. The key is defined by user, and the value is resource policy url. This is to define placement policy with reservation.
  final pulumi.Input<Map<String, String>?>? resourcePolicies,

  /// Specify share-settings to create a shared reservation. This property is optional. For more information about the syntax and options for this field and its subfields, see the guide for creating a shared reservation.
  final pulumi.Input<ShareSettingsComputeV1?>? shareSettings,

  /// Reservation for instances with specific machine shapes.
  final pulumi.Input<AllocationSpecificSKUReservationComputeV1?>?
  specificReservation,

  /// Indicates whether the reservation can be consumed by VMs with affinity for "any" reservation. If the field is set, then only VMs that target the reservation by name can consume from this reservation.
  final pulumi.Input<bool?>? specificReservationRequired,

  /// Zone in which the reservation resides. A zone must be provided if the reservation is created within a commitment.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'resourcePolicies': ?resourcePolicies,
      'shareSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ShareSettingsComputeV1,
            Map<String, dynamic>
          >(shareSettings, (value) => value.toMap()),
      'specificReservation':
          ?pulumi.Input.mapOptionalInputValue<
            AllocationSpecificSKUReservationComputeV1,
            Map<String, dynamic>
          >(specificReservation, (value) => value.toMap()),
      'specificReservationRequired': ?specificReservationRequired,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourcePolicies: pulumi.decodeOptionalInput(
        map['resourcePolicies'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      shareSettings: pulumi.decodeOptionalObjectInput(
        map['shareSettings'],
        ShareSettingsComputeV1.fromMap,
      ),
      specificReservation: pulumi.decodeOptionalObjectInput(
        map['specificReservation'],
        AllocationSpecificSKUReservationComputeV1.fromMap,
      ),
      specificReservationRequired: pulumi.decodeOptionalInput(
        map['specificReservationRequired'],
        pulumi.decodeBool,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
