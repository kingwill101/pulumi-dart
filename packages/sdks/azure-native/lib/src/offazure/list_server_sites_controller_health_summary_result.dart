// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_health_summary_response.dart';

/// Result data returned by listServerSitesControllerHealthSummary.
class const ListServerSitesControllerHealthSummaryResult({
  /// Gets the value of next link.
  final String? nextLink,

  /// Gets the list of SiteHealthSummary.
  final List<SiteHealthSummaryResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SiteHealthSummaryResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, SiteHealthSummaryResponse.fromMap),
      ),
    );
  }
}
