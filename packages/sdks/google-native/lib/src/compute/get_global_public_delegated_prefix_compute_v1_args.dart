// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_v1_get_global_public_delegated_prefix_compute_v1_args_doc}
/// Arguments for getGlobalPublicDelegatedPrefix.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_get_global_public_delegated_prefix_compute_v1_args_doc}
class const GetGlobalPublicDelegatedPrefixComputeV1Args({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> publicDelegatedPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'publicDelegatedPrefix': publicDelegatedPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publicDelegatedPrefix: pulumi.decodeInput(
        map['publicDelegatedPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
