// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_v1_get_url_map_compute_v1_args_doc}
/// Arguments for getUrlMap.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_get_url_map_compute_v1_args_doc}
class const GetUrlMapComputeV1Args({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> urlMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'urlMap': urlMap};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      urlMap: pulumi.decodeInput(map['urlMap'], pulumi.decodeString),
    );
  }
}
