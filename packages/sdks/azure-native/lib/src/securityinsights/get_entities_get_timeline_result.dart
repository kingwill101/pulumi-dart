import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_timeline_item_response.dart';
import 'anomaly_timeline_item_response.dart';
import 'bookmark_timeline_item_response.dart';
import 'security_alert_timeline_item_response.dart';
import 'timeline_results_metadata_response.dart';

/// Result data returned by getEntitiesGetTimeline.
class const GetEntitiesGetTimelineResult({
  /// The metadata from the timeline operation results.
  final TimelineResultsMetadataResponse? metaData,

  /// The timeline result values.
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<GetEntitiesGetTimelineResultValueUnion>? get valueValue =>
      pulumi.decodeOptional<List<GetEntitiesGetTimelineResultValueUnion>>(
        value,
        (items) => pulumi.decodeList<GetEntitiesGetTimelineResultValueUnion>(
          items,
          GetEntitiesGetTimelineResultValueUnion.fromValue,
        ),
      );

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

/// Typed variants selected by the 'kind' wire property.
sealed class GetEntitiesGetTimelineResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetEntitiesGetTimelineResultValueUnion item => item,
    ActivityTimelineItemResponse item =>
      GetEntitiesGetTimelineResultValueUnionAsActivityTimelineItemResponse(
        item,
      ),
    AnomalyTimelineItemResponse item =>
      GetEntitiesGetTimelineResultValueUnionAsAnomalyTimelineItemResponse(item),
    BookmarkTimelineItemResponse item =>
      GetEntitiesGetTimelineResultValueUnionAsBookmarkTimelineItemResponse(
        item,
      ),
    SecurityAlertTimelineItemResponse item =>
      GetEntitiesGetTimelineResultValueUnionAsSecurityAlertTimelineItemResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetEntitiesGetTimelineResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetEntitiesGetTimelineResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Activity' =>
      GetEntitiesGetTimelineResultValueUnionAsActivityTimelineItemResponse(
        ActivityTimelineItemResponse.fromMap(map),
      ),
    'Anomaly' =>
      GetEntitiesGetTimelineResultValueUnionAsAnomalyTimelineItemResponse(
        AnomalyTimelineItemResponse.fromMap(map),
      ),
    'Bookmark' =>
      GetEntitiesGetTimelineResultValueUnionAsBookmarkTimelineItemResponse(
        BookmarkTimelineItemResponse.fromMap(map),
      ),
    'SecurityAlert' =>
      GetEntitiesGetTimelineResultValueUnionAsSecurityAlertTimelineItemResponse(
        SecurityAlertTimelineItemResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetEntitiesGetTimelineResultValueUnion discriminator',
    ),
  };
}

final class const GetEntitiesGetTimelineResultValueUnionAsActivityTimelineItemResponse(
  final ActivityTimelineItemResponse value,
) extends GetEntitiesGetTimelineResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Activity', ...value.toMap()};
}

final class const GetEntitiesGetTimelineResultValueUnionAsAnomalyTimelineItemResponse(
  final AnomalyTimelineItemResponse value,
) extends GetEntitiesGetTimelineResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Anomaly', ...value.toMap()};
}

final class const GetEntitiesGetTimelineResultValueUnionAsBookmarkTimelineItemResponse(
  final BookmarkTimelineItemResponse value,
) extends GetEntitiesGetTimelineResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Bookmark', ...value.toMap()};
}

final class const GetEntitiesGetTimelineResultValueUnionAsSecurityAlertTimelineItemResponse(
  final SecurityAlertTimelineItemResponse value,
) extends GetEntitiesGetTimelineResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'SecurityAlert', ...value.toMap()};
}
