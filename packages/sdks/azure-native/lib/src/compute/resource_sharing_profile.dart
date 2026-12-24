// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

class const ResourceSharingProfile({
  /// Specifies an array of subscription resource IDs that capacity reservation group is shared with. Block Capacity Reservations does not support sharing across subscriptions. **Note:** Minimum api-version: 2023-09-01. Please refer to https://aka.ms/computereservationsharing for more details.
  final pulumi.Input<List<SubResource>?>? subscriptionIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subscriptionIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            subscriptionIds,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subscriptionIds: pulumi.decodeOptionalInput(
        map['subscriptionIds'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
    );
  }
}
