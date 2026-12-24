// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_network_function_group_segment.dart';

class const GetCoreNetworkNetworkFunctionGroup({
  /// AWS regions where the edges are located.
  required final pulumi.Input<List<String>> edgeLocations,

  /// Name of the core network segment.
  required final pulumi.Input<String> name,

  /// Segments associated with the network function group. See `network_function_groups.segments` Block for details.
  required final pulumi.Input<List<GetCoreNetworkNetworkFunctionGroupSegment>>
  segments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeLocations': edgeLocations,
      'name': name,
      'segments':
          pulumi.Input.mapInputValue<
            List<GetCoreNetworkNetworkFunctionGroupSegment>,
            List<Map<String, dynamic>>
          >(
            segments,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkNetworkFunctionGroupSegment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeLocations: pulumi.decodeInput(
        map['edgeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      segments: pulumi.decodeInput(
        map['segments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkNetworkFunctionGroupSegment.fromMap,
        ),
      ),
    );
  }
}
