// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_connection_monitor_endpoint_filter_item.dart';

class const NetworkConnectionMonitorEndpointFilter({
  /// A `item` block as defined below.
  final pulumi.Input<List<NetworkConnectionMonitorEndpointFilterItem>?>? items,

  /// The behaviour type of this endpoint filter. Currently the only allowed value is `Include`. Defaults to `Include`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkConnectionMonitorEndpointFilterItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkConnectionMonitorEndpointFilterItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkConnectionMonitorEndpointFilterItem.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
