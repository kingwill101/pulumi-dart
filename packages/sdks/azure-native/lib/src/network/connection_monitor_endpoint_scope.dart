// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_monitor_endpoint_scope_item.dart';

/// Describes the connection monitor endpoint scope.
class const ConnectionMonitorEndpointScope({
  /// List of items which needs to be excluded from the endpoint scope.
  final pulumi.Input<List<ConnectionMonitorEndpointScopeItem>?>? exclude,

  /// List of items which needs to be included to the endpoint scope.
  final pulumi.Input<List<ConnectionMonitorEndpointScopeItem>?>? include,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclude':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionMonitorEndpointScopeItem>,
            List<Map<String, dynamic>>
          >(
            exclude,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionMonitorEndpointScopeItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'include':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionMonitorEndpointScopeItem>,
            List<Map<String, dynamic>>
          >(
            include,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionMonitorEndpointScopeItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclude: pulumi.decodeOptionalInput(
        map['exclude'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionMonitorEndpointScopeItem.fromMap,
        ),
      ),
      include: pulumi.decodeOptionalInput(
        map['include'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionMonitorEndpointScopeItem.fromMap,
        ),
      ),
    );
  }
}
