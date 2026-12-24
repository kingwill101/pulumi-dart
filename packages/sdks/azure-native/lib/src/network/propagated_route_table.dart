// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// The list of RouteTables to advertise the routes to.
class const PropagatedRouteTable({
  /// The list of resource ids of all the RouteTables.
  final pulumi.Input<List<SubResource>?>? ids,

  /// The list of labels.
  final pulumi.Input<List<String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ids':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            ids,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'labels': ?labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ids: pulumi.decodeOptionalInput(
        map['ids'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
