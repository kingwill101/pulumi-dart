// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_authenticated_origin_pulls_hostname_certificates_result.dart';

/// Result data returned by getAuthenticatedOriginPullsHostnameCertificates.
class const GetAuthenticatedOriginPullsHostnameCertificatesInvokeResult({
  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetAuthenticatedOriginPullsHostnameCertificatesResult>? results,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAuthenticatedOriginPullsHostnameCertificatesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthenticatedOriginPullsHostnameCertificatesResult.fromMap,
        ),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
