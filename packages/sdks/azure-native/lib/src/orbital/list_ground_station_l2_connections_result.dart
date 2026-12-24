// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_id_list_result_response_value.dart';

/// Result data returned by listGroundStationL2Connections.
class const ListGroundStationL2ConnectionsResult({
  /// The URL to get the next set of results.
  final String? nextLink,

  /// A list of Azure Resource IDs.
  final List<ResourceIdListResultResponseValue>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceIdListResultResponseValue,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceIdListResultResponseValue.fromMap,
        ),
      ),
    );
  }
}
