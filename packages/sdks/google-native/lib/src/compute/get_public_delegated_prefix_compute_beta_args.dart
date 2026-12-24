// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_public_delegated_prefix_compute_beta_args_doc}
/// Arguments for getPublicDelegatedPrefix.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_public_delegated_prefix_compute_beta_args_doc}
class const GetPublicDelegatedPrefixComputeBetaArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> publicDelegatedPrefix,
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'publicDelegatedPrefix': publicDelegatedPrefix,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publicDelegatedPrefix: pulumi.decodeInput(
        map['publicDelegatedPrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
