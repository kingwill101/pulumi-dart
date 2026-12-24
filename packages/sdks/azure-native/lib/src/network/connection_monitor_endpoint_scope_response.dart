// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_monitor_endpoint_scope_item_response.dart';

/// Describes the connection monitor endpoint scope.
class const ConnectionMonitorEndpointScopeResponse({
  /// List of items which needs to be excluded from the endpoint scope.
  final pulumi.Input<List<ConnectionMonitorEndpointScopeItemResponse>?>?
  exclude,

  /// List of items which needs to be included to the endpoint scope.
  final pulumi.Input<List<ConnectionMonitorEndpointScopeItemResponse>?>?
  include,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclude':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionMonitorEndpointScopeItemResponse>,
            List<Map<String, dynamic>>
          >(
            exclude,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionMonitorEndpointScopeItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'include':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionMonitorEndpointScopeItemResponse>,
            List<Map<String, dynamic>>
          >(
            include,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionMonitorEndpointScopeItemResponse,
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
          ConnectionMonitorEndpointScopeItemResponse.fromMap,
        ),
      ),
      include: pulumi.decodeOptionalInput(
        map['include'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionMonitorEndpointScopeItemResponse.fromMap,
        ),
      ),
    );
  }
}
