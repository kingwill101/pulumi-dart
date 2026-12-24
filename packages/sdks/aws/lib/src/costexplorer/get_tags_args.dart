// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tags_filter.dart';
import 'get_tags_sort_by.dart';
import 'get_tags_time_period.dart';

/// {@template pulumi_costexplorer_get_tags_get_tags_args_doc}
/// Arguments for getTags.
/// {@endtemplate}
/// {@macro pulumi_costexplorer_get_tags_get_tags_args_doc}
class const GetTagsArgs({
  /// Configuration block for the `Expression` object used to categorize costs. See `filter` block below for details.
  final pulumi.Input<GetTagsFilter?>? filter,

  /// Value that you want to search for.
  final pulumi.Input<String?>? searchString,

  /// Configuration block for the value by which you want to sort the data. `sortBy` block below for details.
  final pulumi.Input<List<GetTagsSortBy>?>? sortBies,

  /// Key of the tag that you want to return values for.
  final pulumi.Input<String?>? tagKey,

  /// Configuration block for the start and end dates for retrieving the dimension values. See `timePeriod` block below for details.
  required final pulumi.Input<GetTagsTimePeriod> timePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'searchString': ?searchString,
      'sortBies':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetTagsSortBy>,
            List<Map<String, dynamic>>
          >(
            sortBies,
            (value) =>
                pulumi.Input.encodeList<GetTagsSortBy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tagKey': ?tagKey,
      'timePeriod':
          pulumi.Input.mapInputValue<GetTagsTimePeriod, Map<String, dynamic>>(
            timePeriod,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetTagsFilter.fromMap,
      ),
      searchString: pulumi.decodeOptionalInput(
        map['searchString'],
        pulumi.decodeString,
      ),
      sortBies: pulumi.decodeOptionalInput(
        map['sortBies'],
        (value) => pulumi.decodeObjectList(value, GetTagsSortBy.fromMap),
      ),
      tagKey: pulumi.decodeOptionalInput(map['tagKey'], pulumi.decodeString),
      timePeriod: pulumi.decodeObjectInput(
        map['timePeriod'],
        GetTagsTimePeriod.fromMap,
      ),
    );
  }
}
