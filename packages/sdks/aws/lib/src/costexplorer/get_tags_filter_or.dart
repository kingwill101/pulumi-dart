// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tags_filter_or_cost_category.dart';
import 'get_tags_filter_or_dimension.dart';
import 'get_tags_filter_or_tags.dart';

class const GetTagsFilterOr({
  /// Configuration block for the filter that's based on `CostCategory` values. See `costCategory` block below for details.
  final pulumi.Input<GetTagsFilterOrCostCategory?>? costCategory,

  /// Configuration block for the specific `Dimension` to use for `Expression`. See `dimension` block below for details.
  final pulumi.Input<GetTagsFilterOrDimension?>? dimension,

  /// Tags that match your request.
  final pulumi.Input<GetTagsFilterOrTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterOrCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterOrDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            GetTagsFilterOrTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        GetTagsFilterOrCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        GetTagsFilterOrDimension.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        GetTagsFilterOrTags.fromMap,
      ),
    );
  }
}
