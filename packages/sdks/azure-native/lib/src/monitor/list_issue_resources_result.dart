// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'related_resource_response.dart';

/// Result data returned by listIssueResources.
class const ListIssueResourcesResult({
  /// The link to the next page of items
  final String? nextLink,

  /// The RelatedResource items on this page
  final List<RelatedResourceResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RelatedResourceResponse,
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
            pulumi.decodeObjectList(value, RelatedResourceResponse.fromMap),
      ),
    );
  }
}
