// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tags_filter_and_cost_category.dart';
import 'get_tags_filter_and_dimension.dart';
import 'get_tags_filter_and_tags.dart';

class const GetTagsFilterAnd({
  /// Configuration block for the filter that's based on `CostCategory` values. See `costCategory` block below for details.
  final pulumi.Input<GetTagsFilterAndCostCategory?>? costCategory,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See `dimension` block below for details.
  final pulumi.Input<GetTagsFilterAndDimension?>? dimension,

  /// Tags that match your request.
  final pulumi.Input<GetTagsFilterAndTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterAndCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterAndDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterAndTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        GetTagsFilterAndCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        GetTagsFilterAndDimension.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        GetTagsFilterAndTags.fromMap,
      ),
    );
  }
}
