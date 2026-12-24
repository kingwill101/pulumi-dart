// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_packs_result.dart';

/// Result data returned by getCertificatePacks.
class const GetCertificatePacksInvokeResult({
  /// Specify the deployment environment for the certificate packs.
  /// Available values: "staging", "production".
  final String? deploy,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetCertificatePacksResult>? results,

  /// Include Certificate Packs of all statuses, not just active ones.
  /// Available values: "all".
  final String? status,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploy': ?deploy,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificatePacksResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploy: pulumi.decodeOptional(map['deploy'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetCertificatePacksResult.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
