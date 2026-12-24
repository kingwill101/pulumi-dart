// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'limit_range_item.dart';

/// LimitRangeSpec defines a min/max usage limit for resources that match on kind.
class const LimitRangeSpec({
  /// Limits is the list of LimitRangeItem objects that are enforced.
  required final pulumi.Input<List<LimitRangeItem>> limits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limits':
          pulumi.Input.mapInputValue<
            List<LimitRangeItem>,
            List<Map<String, dynamic>>
          >(
            limits,
            (value) =>
                pulumi.Input.encodeList<LimitRangeItem, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limits: pulumi.decodeInput(
        map['limits'],
        (value) => pulumi.decodeObjectList(value, LimitRangeItem.fromMap),
      ),
    );
  }
}
