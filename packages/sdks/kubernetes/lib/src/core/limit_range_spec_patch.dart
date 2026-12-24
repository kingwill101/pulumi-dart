// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'limit_range_item_patch.dart';

/// LimitRangeSpec defines a min/max usage limit for resources that match on kind.
class const LimitRangeSpecPatch({
  /// Limits is the list of LimitRangeItem objects that are enforced.
  final pulumi.Input<List<LimitRangeItemPatch>?>? limits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            List<LimitRangeItemPatch>,
            List<Map<String, dynamic>>
          >(
            limits,
            (value) =>
                pulumi.Input.encodeList<
                  LimitRangeItemPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limits: pulumi.decodeOptionalInput(
        map['limits'],
        (value) => pulumi.decodeObjectList(value, LimitRangeItemPatch.fromMap),
      ),
    );
  }
}
