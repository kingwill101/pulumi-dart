// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'selection_condition_string_equal.dart';
import 'selection_condition_string_like.dart';
import 'selection_condition_string_not_equal.dart';
import 'selection_condition_string_not_like.dart';

class const SelectionCondition({
  /// Filters the values of your tagged resources for only those resources that you tagged with the same value. Also called "exact matching". See below for details.
  final pulumi.Input<List<SelectionConditionStringEqual>?>? stringEquals,

  /// Filters the values of your tagged resources for matching tag values with the use of a wildcard character (`*`) anywhere in the string. For example, `prod*` or `*rod*` matches the tag value `production`. See below for details.
  final pulumi.Input<List<SelectionConditionStringLike>?>? stringLikes,

  /// Filters the values of your tagged resources for only those resources that you tagged that do not have the same value. Also called "negated matching". See below for details.
  final pulumi.Input<List<SelectionConditionStringNotEqual>?>? stringNotEquals,

  /// Filters the values of your tagged resources for non-matching tag values with the use of a wildcard character (`*`) anywhere in the string. See below for details.
  final pulumi.Input<List<SelectionConditionStringNotLike>?>? stringNotLikes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stringEquals':
          ?pulumi.Input.mapOptionalInputValue<
            List<SelectionConditionStringEqual>,
            List<Map<String, dynamic>>
          >(
            stringEquals,
            (value) =>
                pulumi.Input.encodeList<
                  SelectionConditionStringEqual,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringLikes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SelectionConditionStringLike>,
            List<Map<String, dynamic>>
          >(
            stringLikes,
            (value) =>
                pulumi.Input.encodeList<
                  SelectionConditionStringLike,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringNotEquals':
          ?pulumi.Input.mapOptionalInputValue<
            List<SelectionConditionStringNotEqual>,
            List<Map<String, dynamic>>
          >(
            stringNotEquals,
            (value) =>
                pulumi.Input.encodeList<
                  SelectionConditionStringNotEqual,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringNotLikes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SelectionConditionStringNotLike>,
            List<Map<String, dynamic>>
          >(
            stringNotLikes,
            (value) =>
                pulumi.Input.encodeList<
                  SelectionConditionStringNotLike,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stringEquals: pulumi.decodeOptionalInput(
        map['stringEquals'],
        (value) => pulumi.decodeObjectList(
          value,
          SelectionConditionStringEqual.fromMap,
        ),
      ),
      stringLikes: pulumi.decodeOptionalInput(
        map['stringLikes'],
        (value) => pulumi.decodeObjectList(
          value,
          SelectionConditionStringLike.fromMap,
        ),
      ),
      stringNotEquals: pulumi.decodeOptionalInput(
        map['stringNotEquals'],
        (value) => pulumi.decodeObjectList(
          value,
          SelectionConditionStringNotEqual.fromMap,
        ),
      ),
      stringNotLikes: pulumi.decodeOptionalInput(
        map['stringNotLikes'],
        (value) => pulumi.decodeObjectList(
          value,
          SelectionConditionStringNotLike.fromMap,
        ),
      ),
    );
  }
}
