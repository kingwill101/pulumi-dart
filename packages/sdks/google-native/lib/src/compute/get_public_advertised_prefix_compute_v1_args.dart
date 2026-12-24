// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_v1_get_public_advertised_prefix_compute_v1_args_doc}
/// Arguments for getPublicAdvertisedPrefix.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_get_public_advertised_prefix_compute_v1_args_doc}
class const GetPublicAdvertisedPrefixComputeV1Args({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> publicAdvertisedPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'publicAdvertisedPrefix': publicAdvertisedPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publicAdvertisedPrefix: pulumi.decodeInput(
        map['publicAdvertisedPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
