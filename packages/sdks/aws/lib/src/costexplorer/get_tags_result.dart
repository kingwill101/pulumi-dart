// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tags_filter.dart';
import 'get_tags_sort_by.dart';
import 'get_tags_time_period.dart';

/// Result data returned by getTags.
class const GetTagsResult({
  final GetTagsFilter? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? searchString,
  final List<GetTagsSortBy>? sortBies,
  final String? tagKey,

  /// Tags that match your request.
  final List<String>? tags,
  final GetTagsTimePeriod? timePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter?.toMap(),
      'id': ?id,
      'searchString': ?searchString,
      'sortBies': ?switch (sortBies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTagsSortBy, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tagKey': ?tagKey,
      'tags': ?tags,
      'timePeriod': ?timePeriod?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeNullableObject(map['filter'], GetTagsFilter.fromMap),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      searchString: pulumi.decodeOptional(
        map['searchString'],
        pulumi.decodeString,
      ),
      sortBies: pulumi.decodeOptional(
        map['sortBies'],
        (value) => pulumi.decodeObjectList(value, GetTagsSortBy.fromMap),
      ),
      tagKey: pulumi.decodeOptional(map['tagKey'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timePeriod: pulumi.decodeNullableObject(
        map['timePeriod'],
        GetTagsTimePeriod.fromMap,
      ),
    );
  }
}
