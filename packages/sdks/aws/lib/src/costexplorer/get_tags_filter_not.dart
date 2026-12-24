// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tags_filter_not_cost_category.dart';
import 'get_tags_filter_not_dimension.dart';
import 'get_tags_filter_not_tags.dart';

class const GetTagsFilterNot({
  /// Configuration block for the filter that's based on `CostCategory` values. See `costCategory` block below for details.
  final pulumi.Input<GetTagsFilterNotCostCategory?>? costCategory,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See `dimension` block below for details.
  final pulumi.Input<GetTagsFilterNotDimension?>? dimension,

  /// Tags that match your request.
  final pulumi.Input<GetTagsFilterNotTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterNotCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterNotDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterNotTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        GetTagsFilterNotCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        GetTagsFilterNotDimension.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        GetTagsFilterNotTags.fromMap,
      ),
    );
  }
}
