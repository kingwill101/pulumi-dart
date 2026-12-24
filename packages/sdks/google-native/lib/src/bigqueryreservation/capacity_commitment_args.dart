// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_commitment_edition.dart';
import 'capacity_commitment_plan.dart';
import 'capacity_commitment_renewal_plan.dart';

/// {@template pulumi_bigqueryreservation_v1_capacity_commitment_args_doc}
/// The set of arguments for CapacityCommitment.
/// {@endtemplate}
/// {@macro pulumi_bigqueryreservation_v1_capacity_commitment_args_doc}
class const CapacityCommitmentArgs({
  /// The optional capacity commitment ID. Capacity commitment name will be generated automatically if this field is empty. This field must only contain lower case alphanumeric characters or dashes. The first and last character cannot be a dash. Max length is 64 characters. NOTE: this ID won't be kept if the capacity commitment is split or merged.
  final pulumi.Input<String?>? capacityCommitmentId,

  /// Edition of the capacity commitment.
  final pulumi.Input<CapacityCommitmentEdition?>? edition,

  /// If true, fail the request if another project in the organization has a capacity commitment.
  final pulumi.Input<bool?>? enforceSingleAdminProjectPerOrg,
  final pulumi.Input<String?>? location,

  /// Applicable only for commitments located within one of the BigQuery multi-regions (US or EU). If set to true, this commitment is placed in the organization's secondary region which is designated for disaster recovery purposes. If false, this commitment is placed in the organization's default region. NOTE: this is a preview feature. Project must be allow-listed in order to set this field.
  final pulumi.Input<bool?>? multiRegionAuxiliary,

  /// Capacity commitment commitment plan.
  final pulumi.Input<CapacityCommitmentPlan?>? plan,
  final pulumi.Input<String?>? project,

  /// The plan this capacity commitment is converted to after commitment_end_time passes. Once the plan is changed, committed period is extended according to commitment plan. Only applicable for ANNUAL and TRIAL commitments.
  final pulumi.Input<CapacityCommitmentRenewalPlan?>? renewalPlan,

  /// Number of slots in this commitment.
  final pulumi.Input<String?>? slotCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityCommitmentId': ?capacityCommitmentId,
      'edition':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityCommitmentEdition,
            String
          >(edition, (value) => value.wireValue),
      'enforceSingleAdminProjectPerOrg': ?enforceSingleAdminProjectPerOrg,
      'location': ?location,
      'multiRegionAuxiliary': ?multiRegionAuxiliary,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<CapacityCommitmentPlan, String>(
            plan,
            (value) => value.wireValue,
          ),
      'project': ?project,
      'renewalPlan':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityCommitmentRenewalPlan,
            String
          >(renewalPlan, (value) => value.wireValue),
      'slotCount': ?slotCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityCommitmentId: pulumi.decodeOptionalInput(
        map['capacityCommitmentId'],
        pulumi.decodeString,
      ),
      edition: pulumi.decodeEnumOptionalInput(
        map['edition'],
        CapacityCommitmentEdition.fromValue,
      ),
      enforceSingleAdminProjectPerOrg: pulumi.decodeOptionalInput(
        map['enforceSingleAdminProjectPerOrg'],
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
      plan: pulumi.decodeEnumOptionalInput(
        map['plan'],
        CapacityCommitmentPlan.fromValue,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      renewalPlan: pulumi.decodeEnumOptionalInput(
        map['renewalPlan'],
        CapacityCommitmentRenewalPlan.fromValue,
      ),
      slotCount: pulumi.decodeOptionalInput(
        map['slotCount'],
        pulumi.decodeString,
      ),
    );
  }
}
