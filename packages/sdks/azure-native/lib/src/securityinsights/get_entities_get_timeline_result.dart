// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'timeline_results_metadata_response.dart';

/// Result data returned by getEntitiesGetTimeline.
class const GetEntitiesGetTimelineResult({
  /// The metadata from the timeline operation results.
  final TimelineResultsMetadataResponse? metaData,

  /// The timeline result values.
  final List<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metaData': ?metaData?.toMap(), 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metaData: pulumi.decodeNullableObject(
        map['metaData'],
        TimelineResultsMetadataResponse.fromMap,
      ),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
