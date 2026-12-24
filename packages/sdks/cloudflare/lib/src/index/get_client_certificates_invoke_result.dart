// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_client_certificates_result.dart';

/// Result data returned by getClientCertificates.
class const GetClientCertificatesInvokeResult({
  /// Limit to the number of records returned.
  final int? limit,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Offset the results.
  final int? offset,

  /// The items returned by the data source
  final List<GetClientCertificatesResult>? results,

  /// Client Certitifcate Status to filter results by.
  /// Available values: "all", "active", "pending*reactivation", "pending*revocation", "revoked".
  final String? status,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limit': ?limit,
      'maxItems': ?maxItems,
      'offset': ?offset,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClientCertificatesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeOptional(map['limit'], pulumi.decodeInt),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      offset: pulumi.decodeOptional(map['offset'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetClientCertificatesResult.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
