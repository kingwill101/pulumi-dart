// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CapacityCommitment resources.
class const CapacityCommitmentState({
  /// The optional capacity commitment ID. Capacity commitment name will be generated automatically if this field is
  /// empty. This field must only contain lower case alphanumeric characters or dashes. The first and last character
  /// cannot be a dash. Max length is 64 characters. NOTE: this ID won't be kept if the capacity commitment is split
  /// or merged.
  final pulumi.Input<String?>? capacityCommitmentId,

  /// The start of the current commitment period. It is applicable only for ACTIVE capacity commitments.
  final pulumi.Input<String?>? commitmentEndTime,

  /// The start of the current commitment period. It is applicable only for ACTIVE capacity commitments.
  final pulumi.Input<String?>? commitmentStartTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The edition type. Valid values are STANDARD, ENTERPRISE, ENTERPRISE_PLUS
  final pulumi.Input<String?>? edition,

  /// If true, fail the request if another project in the organization has a capacity commitment.
  final pulumi.Input<String?>? enforceSingleAdminProjectPerOrg,

  /// The geographic location where the transfer config should reside.
  /// Examples: US, EU, asia-northeast1. The default value is US.
  final pulumi.Input<String?>? location,

  /// The resource name of the capacity commitment, e.g., projects/myproject/locations/US/capacityCommitments/123
  final pulumi.Input<String?>? name,

  /// Capacity commitment plan. Valid values are at https://cloud.google.com/bigquery/docs/reference/reservations/rpc/google.cloud.bigquery.reservation.v1#commitmentplan
  final pulumi.Input<String?>? plan,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The plan this capacity commitment is converted to after commitmentEndTime passes. Once the plan is changed, committed period is extended according to commitment plan. Only applicable for some commitment plans.
  final pulumi.Input<String?>? renewalPlan,

  /// Number of slots in this commitment.
  final pulumi.Input<int?>? slotCount,

  /// State of the commitment
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityCommitmentId': ?capacityCommitmentId,
      'commitmentEndTime': ?commitmentEndTime,
      'commitmentStartTime': ?commitmentStartTime,
      'deletionPolicy': ?deletionPolicy,
      'edition': ?edition,
      'enforceSingleAdminProjectPerOrg': ?enforceSingleAdminProjectPerOrg,
      'location': ?location,
      'name': ?name,
      'plan': ?plan,
      'project': ?project,
      'renewalPlan': ?renewalPlan,
      'slotCount': ?slotCount,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityCommitmentId: pulumi.decodeOptionalInput(
        map['capacityCommitmentId'],
        pulumi.decodeString,
      ),
      commitmentEndTime: pulumi.decodeOptionalInput(
        map['commitmentEndTime'],
        pulumi.decodeString,
      ),
      commitmentStartTime: pulumi.decodeOptionalInput(
        map['commitmentStartTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      enforceSingleAdminProjectPerOrg: pulumi.decodeOptionalInput(
        map['enforceSingleAdminProjectPerOrg'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptionalInput(map['plan'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      renewalPlan: pulumi.decodeOptionalInput(
        map['renewalPlan'],
        pulumi.decodeString,
      ),
      slotCount: pulumi.decodeOptionalInput(map['slotCount'], pulumi.decodeInt),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
