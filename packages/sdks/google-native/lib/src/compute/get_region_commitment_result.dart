// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment_resource_status_response.dart';
import 'license_resource_commitment_response.dart';
import 'reservation_response.dart';
import 'resource_commitment_response.dart';

/// Result data returned by getRegionCommitment.
class const GetRegionCommitmentResult({
  /// Specifies whether to enable automatic renewal for the commitment. The default value is false if not specified. The field can be updated until the day of the commitment expiration at 12:00am PST. If the field is set to true, the commitment will be automatically renewed for either one or three years according to the terms of the existing commitment.
  final bool? autoRenew,

  /// The category of the commitment. Category MACHINE specifies commitments composed of machine resources such as VCPU or MEMORY, listed in resources. Category LICENSE specifies commitments composed of software licenses, listed in licenseResources. Note that only MACHINE commitments should have a Type specified.
  final String? category,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// Commitment end time in RFC3339 text format.
  final String? endTimestamp,

  /// Specifies the already existing reservations to attach to the Commitment. This field is optional, and it can be a full or partial URL. For example, the following are valid URLs to an reservation: - https://www.googleapis.com/compute/v1/projects/project/zones/zone /reservations/reservation - projects/project/zones/zone/reservations/reservation
  final List<String>? existingReservations,

  /// Type of the resource. Always compute#commitment for commitments.
  final String? kind,

  /// The license specification required as part of a license commitment.
  final LicenseResourceCommitmentResponse? licenseResource,

  /// List of source commitments to be merged into a new commitment.
  final List<String>? mergeSourceCommitments,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// The plan for this commitment, which determines duration and discount rate. The currently supported plans are TWELVE_MONTH (1 year), and THIRTY_SIX_MONTH (3 years).
  final String? plan,

  /// URL of the region where this commitment may be used.
  final String? region,

  /// List of create-on-create reseravtions for this commitment.
  final List<ReservationResponse>? reservations,

  /// Status information for Commitment resource.
  final CommitmentResourceStatusResponse? resourceStatus,

  /// A list of commitment amounts for particular resources. Note that VCPU and MEMORY resource commitments must occur together.
  final List<ResourceCommitmentResponse>? resources,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// Source commitment to be split into a new commitment.
  final String? splitSourceCommitment,

  /// Commitment start time in RFC3339 text format.
  final String? startTimestamp,

  /// Status of the commitment with regards to eventual expiration (each commitment has an end date defined). One of the following values: NOT_YET_ACTIVE, ACTIVE, EXPIRED.
  final String? status,

  /// An optional, human-readable explanation of the status.
  final String? statusMessage,

  /// The type of commitment, which affects the discount rate and the eligible resources. Type MEMORY_OPTIMIZED specifies a commitment that will only apply to memory optimized machines. Type ACCELERATOR_OPTIMIZED specifies a commitment that will only apply to accelerator optimized machines.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'category': ?category,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'endTimestamp': ?endTimestamp,
      'existingReservations': ?existingReservations,
      'kind': ?kind,
      'licenseResource': ?licenseResource?.toMap(),
      'mergeSourceCommitments': ?mergeSourceCommitments,
      'name': ?name,
      'plan': ?plan,
      'region': ?region,
      'reservations': ?switch (reservations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ReservationResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceStatus': ?resourceStatus?.toMap(),
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceCommitmentResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'splitSourceCommitment': ?splitSourceCommitment,
      'startTimestamp': ?startTimestamp,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRenew: pulumi.decodeOptional(map['autoRenew'], pulumi.decodeBool),
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endTimestamp: pulumi.decodeOptional(
        map['endTimestamp'],
        pulumi.decodeString,
      ),
      existingReservations: pulumi.decodeOptional(
        map['existingReservations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      licenseResource: pulumi.decodeNullableObject(
        map['licenseResource'],
        LicenseResourceCommitmentResponse.fromMap,
      ),
      mergeSourceCommitments: pulumi.decodeOptional(
        map['mergeSourceCommitments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptional(map['plan'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      reservations: pulumi.decodeOptional(
        map['reservations'],
        (value) => pulumi.decodeObjectList(value, ReservationResponse.fromMap),
      ),
      resourceStatus: pulumi.decodeNullableObject(
        map['resourceStatus'],
        CommitmentResourceStatusResponse.fromMap,
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceCommitmentResponse.fromMap),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      splitSourceCommitment: pulumi.decodeOptional(
        map['splitSourceCommitment'],
        pulumi.decodeString,
      ),
      startTimestamp: pulumi.decodeOptional(
        map['startTimestamp'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
