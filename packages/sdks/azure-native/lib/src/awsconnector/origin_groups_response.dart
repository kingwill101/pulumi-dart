// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_group_response.dart';

/// Definition of OriginGroups
class const OriginGroupsResponse({
  /// The items (origin groups) in a distribution.
  final pulumi.Input<List<OriginGroupResponse>?>? items,

  /// The number of origin groups.
  final pulumi.Input<int?>? quantity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<OriginGroupResponse>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  OriginGroupResponse,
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
        (value) => pulumi.decodeObjectList(value, OriginGroupResponse.fromMap),
      ),
      quantity: pulumi.decodeOptionalInput(map['quantity'], pulumi.decodeInt),
    );
  }
}
