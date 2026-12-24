// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tags_filter_and.dart';
import 'get_tags_filter_cost_category.dart';
import 'get_tags_filter_dimension.dart';
import 'get_tags_filter_not.dart';
import 'get_tags_filter_or.dart';
import 'get_tags_filter_tags.dart';

class const GetTagsFilter({
  /// Return results that match both `Dimension` objects.
  final pulumi.Input<List<GetTagsFilterAnd>?>? ands,

  /// Configuration block for the filter that's based on `CostCategory` values. See `costCategory` block below for details.
  final pulumi.Input<GetTagsFilterCostCategory?>? costCategory,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See `dimension` block below for details.
  final pulumi.Input<GetTagsFilterDimension?>? dimension,

  /// Return results that match both `Dimension` object.
  final pulumi.Input<GetTagsFilterNot?>? not,

  /// Return results that match both `Dimension` object.
  final pulumi.Input<List<GetTagsFilterOr>?>? ors,

  /// Tags that match your request.
  final pulumi.Input<GetTagsFilterTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetTagsFilterAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<GetTagsFilterAnd, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterNot,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'ors':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetTagsFilterOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<GetTagsFilterOr, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeOptionalInput(
        map['ands'],
        (value) => pulumi.decodeObjectList(value, GetTagsFilterAnd.fromMap),
      ),
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        GetTagsFilterCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        GetTagsFilterDimension.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(
        map['not'],
        GetTagsFilterNot.fromMap,
      ),
      ors: pulumi.decodeOptionalInput(
        map['ors'],
        (value) => pulumi.decodeObjectList(value, GetTagsFilterOr.fromMap),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        GetTagsFilterTags.fromMap,
      ),
    );
  }
}
