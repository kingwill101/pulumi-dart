// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_group_member.dart';

/// Definition of OriginGroupMembers
class const OriginGroupMembers({
  /// Items (origins) in an origin group.
  final pulumi.Input<List<OriginGroupMember>?>? items,

  /// The number of origins in an origin group.
  final pulumi.Input<int?>? quantity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<OriginGroupMember>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  OriginGroupMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quantity': ?quantity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(value, OriginGroupMember.fromMap),
      ),
      quantity: pulumi.decodeOptionalInput(map['quantity'], pulumi.decodeInt),
    );
  }
}
