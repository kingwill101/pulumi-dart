// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_commitment_license_resource.dart';
import 'region_commitment_params.dart';
import 'region_commitment_resource.dart';

/// Input properties used for looking up and filtering RegionCommitment resources.
class const RegionCommitmentState({
  /// Specifies whether to enable automatic renewal for the commitment.
  /// The default value is false if not specified.
  /// If the field is set to true, the commitment will be automatically renewed for either
  /// one or three years according to the terms of the existing commitment.
  final pulumi.Input<bool?>? autoRenew,

  /// The category of the commitment. Category MACHINE specifies commitments composed of
  /// machine resources such as VCPU or MEMORY, listed in resources. Category LICENSE
  /// specifies commitments composed of software licenses, listed in licenseResources.
  /// Note that only MACHINE commitments should have a Type specified.
  /// Possible values are: `LICENSE`, `MACHINE`.
  final pulumi.Input<String?>? category,

  /// Unique identifier for the resource.
  final pulumi.Input<int?>? commitmentId,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// Commitment end time in RFC3339 text format.
  final pulumi.Input<String?>? endTimestamp,

  /// Specifies the already existing reservations to attach to the Commitment. This field will suppress
  /// diffs that change the value from empty to non-empty. To force changing this field from empty to non-empty,
  /// change another field at the same time.
  final pulumi.Input<String?>? existingReservations,

  /// The license specification required as part of a license commitment.
  /// Structure is documented below.
  final pulumi.Input<RegionCommitmentLicenseResource?>? licenseResource,

  /// Name of the resource. The name must be 1-63 characters long and match
  /// the regular expression `a-z?` which means the
  /// first character must be a lowercase letter, and all following
  /// characters must be a dash, lowercase letter, or digit, except the last
  /// character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// Additional params passed with the request, but not persisted as part of resource payload
  /// Structure is documented below.
  final pulumi.Input<RegionCommitmentParams?>? params,

  /// The plan for this commitment, which determines duration and discount rate.
  /// The currently supported plans are TWELVE_MONTH (1 year), and THIRTY_SIX_MONTH (3 years).
  /// Possible values are: `TWELVE_MONTH`, `THIRTY_SIX_MONTH`.
  final pulumi.Input<String?>? plan,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// URL of the region where this commitment may be used.
  final pulumi.Input<String?>? region,

  /// A list of commitment amounts for particular resources.
  /// Note that VCPU and MEMORY resource commitments must occur together.
  /// Structure is documented below.
  final pulumi.Input<List<RegionCommitmentResource>?>? resources,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// Commitment start time in RFC3339 text format.
  final pulumi.Input<String?>? startTimestamp,

  /// Status of the commitment with regards to eventual expiration
  /// (each commitment has an end date defined).
  final pulumi.Input<String?>? status,

  /// A human-readable explanation of the status.
  final pulumi.Input<String?>? statusMessage,

  /// The type of commitment, which affects the discount rate and the eligible resources.
  /// The type could be one of the following value: `MEMORY_OPTIMIZED`, `ACCELERATOR_OPTIMIZED`,
  /// `GENERAL_PURPOSE`, `GENERAL_PURPOSE_N2`, `GENERAL_PURPOSE_N2D`, `GENERAL_PURPOSE_E2`,
  /// `GENERAL_PURPOSE_T2D`, `GENERAL_PURPOSE_C3`, `COMPUTE_OPTIMIZED_C2`, `COMPUTE_OPTIMIZED_C2D` and
  /// `GRAPHICS_OPTIMIZED_G2`
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'category': ?category,
      'commitmentId': ?commitmentId,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'endTimestamp': ?endTimestamp,
      'existingReservations': ?existingReservations,
      'licenseResource':
          ?pulumi.Input.mapOptionalInputValue<
            RegionCommitmentLicenseResource,
            Map<String, dynamic>
          >(licenseResource, (value) => value.toMap()),
      'name': ?name,
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            RegionCommitmentParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'plan': ?plan,
      'project': ?project,
      'region': ?region,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionCommitmentResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  RegionCommitmentResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selfLink': ?selfLink,
      'startTimestamp': ?startTimestamp,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      commitmentId: pulumi.decodeOptionalInput(
        map['commitmentId'],
        pulumi.decodeInt,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endTimestamp: pulumi.decodeOptionalInput(
        map['endTimestamp'],
        pulumi.decodeString,
      ),
      existingReservations: pulumi.decodeOptionalInput(
        map['existingReservations'],
        pulumi.decodeString,
      ),
      licenseResource: pulumi.decodeOptionalObjectInput(
        map['licenseResource'],
        RegionCommitmentLicenseResource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        RegionCommitmentParams.fromMap,
      ),
      plan: pulumi.decodeOptionalInput(map['plan'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) =>
            pulumi.decodeObjectList(value, RegionCommitmentResource.fromMap),
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      startTimestamp: pulumi.decodeOptionalInput(
        map['startTimestamp'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
