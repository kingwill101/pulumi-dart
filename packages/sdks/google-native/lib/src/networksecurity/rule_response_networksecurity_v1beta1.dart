// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination_response_networksecurity_v1beta1.dart';
import 'source_response_networksecurity_v1beta1.dart';

/// Specification of rules.
class const RuleResponseNetworksecurityV1beta1({
  /// Optional. List of attributes for the traffic destination. All of the destinations must match. A destination is a match if a request matches all the specified hosts, ports, methods and headers. If not set, the action specified in the 'action' field will be applied without any rule checks for the destination.
  required final pulumi.Input<List<DestinationResponseNetworksecurityV1beta1>>
  destinations,

  /// Optional. List of attributes for the traffic source. All of the sources must match. A source is a match if both principals and ip_blocks match. If not set, the action specified in the 'action' field will be applied without any rule checks for the source.
  required final pulumi.Input<List<SourceResponseNetworksecurityV1beta1>>
  sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          pulumi.Input.mapInputValue<
            List<DestinationResponseNetworksecurityV1beta1>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  DestinationResponseNetworksecurityV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sources':
          pulumi.Input.mapInputValue<
            List<SourceResponseNetworksecurityV1beta1>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  SourceResponseNetworksecurityV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          DestinationResponseNetworksecurityV1beta1.fromMap,
        ),
      ),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(
          value,
          SourceResponseNetworksecurityV1beta1.fromMap,
        ),
      ),
    );
  }
}
