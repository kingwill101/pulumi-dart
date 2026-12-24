// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wire_group_topology_endpoint.dart';

class const WireGroupTopology({
  /// Endpoints grouped by location, each mapping to interconnect configurations.
  /// Structure is documented below.
  final pulumi.Input<List<WireGroupTopologyEndpoint>?>? endpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<WireGroupTopologyEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  WireGroupTopologyEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, WireGroupTopologyEndpoint.fromMap),
      ),
    );
  }
}
