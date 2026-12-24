// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// The list of RouteTables to advertise the routes to.
class const PropagatedRouteTableResponse({
  /// The list of resource ids of all the RouteTables.
  final pulumi.Input<List<SubResourceResponse>?>? ids,

  /// The list of labels.
  final pulumi.Input<List<String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ids':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            ids,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ids: pulumi.decodeOptionalInput(
        map['ids'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
