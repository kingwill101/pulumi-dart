// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_impacted_resource_response.dart';

/// Result data returned by listSecurityAdvisoryImpactedResourceBySubscriptionIdAndEventId.
class const ListSecurityAdvisoryImpactedResourceBySubscriptionIdAndEventIdResult({
  /// The URI to fetch the next page of events. Call ListNext() with this URI to fetch the next page of impacted resource.
  final String? nextLink,

  /// The list of eventImpactedResources.
  final List<EventImpactedResourceResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EventImpactedResourceResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          EventImpactedResourceResponse.fromMap,
        ),
      ),
    );
  }
}
