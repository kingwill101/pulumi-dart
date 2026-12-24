// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_group.dart';

/// Definition of OriginGroups
class const OriginGroups({
  /// The items (origin groups) in a distribution.
  final pulumi.Input<List<OriginGroup>?>? items,

  /// The number of origin groups.
  final pulumi.Input<int?>? quantity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<OriginGroup>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<OriginGroup, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'quantity': ?quantity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(value, OriginGroup.fromMap),
      ),
      quantity: pulumi.decodeOptionalInput(map['quantity'], pulumi.decodeInt),
    );
  }
}
