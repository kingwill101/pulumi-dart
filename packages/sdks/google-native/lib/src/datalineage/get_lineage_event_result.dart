// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_lineage_v1_event_link_response.dart';

/// Result data returned by getLineageEvent.
class const GetLineageEventResult({
  /// Optional. The end of the transformation which resulted in this lineage event. For streaming scenarios, it should be the end of the period from which the lineage is being reported.
  final String? endTime,

  /// Optional. List of source-target pairs. Can't contain more than 100 tuples.
  final List<GoogleCloudDatacatalogLineageV1EventLinkResponse>? links,

  /// Immutable. The resource name of the lineage event. Format: `projects/{project}/locations/{location}/processes/{process}/runs/{run}/lineageEvents/{lineage_event}`. Can be specified or auto-assigned. {lineage_event} must be not longer than 200 characters and only contain characters in a set: `a-zA-Z0-9_-:.`
  final String? name,

  /// The beginning of the transformation which resulted in this lineage event. For streaming scenarios, it should be the beginning of the period from which the lineage is being reported.
  final String? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'links': ?switch (links) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDatacatalogLineageV1EventLinkResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      links: pulumi.decodeOptional(
        map['links'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogLineageV1EventLinkResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
    );
  }
}
