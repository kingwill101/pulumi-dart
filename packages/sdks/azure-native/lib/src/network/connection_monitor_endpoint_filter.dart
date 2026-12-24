// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_monitor_endpoint_filter_item.dart';

/// Describes the connection monitor endpoint filter.
class const ConnectionMonitorEndpointFilter({
  /// List of items in the filter.
  final pulumi.Input<List<ConnectionMonitorEndpointFilterItem>?>? items,

  /// The behavior of the endpoint filter. Currently only 'Include' is supported.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionMonitorEndpointFilterItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionMonitorEndpointFilterItem,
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
          ConnectionMonitorEndpointFilterItem.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
