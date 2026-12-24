// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_region_commitment_compute_beta_args_doc}
/// Arguments for getRegionCommitment.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_region_commitment_compute_beta_args_doc}
class const GetRegionCommitmentComputeBetaArgs({
  required final pulumi.Input<String> commitment,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitment': commitment,
      'project': ?project,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitment: pulumi.decodeInput(map['commitment'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
