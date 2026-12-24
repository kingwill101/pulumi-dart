// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_certificate_packs_get_certificate_packs_args_doc}
/// Arguments for getCertificatePacks.
/// {@endtemplate}
/// {@macro pulumi_index_get_certificate_packs_get_certificate_packs_args_doc}
class const GetCertificatePacksArgs({
  /// Specify the deployment environment for the certificate packs.
  /// Available values: "staging", "production".
  final pulumi.Input<String?>? deploy,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Include Certificate Packs of all statuses, not just active ones.
  /// Available values: "all".
  final pulumi.Input<String?>? status,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploy': ?deploy,
      'maxItems': ?maxItems,
      'status': ?status,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploy: pulumi.decodeOptionalInput(map['deploy'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
