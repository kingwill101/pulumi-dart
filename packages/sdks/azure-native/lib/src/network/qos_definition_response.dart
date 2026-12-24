// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'qos_ip_range_response.dart';
import 'qos_port_range_response.dart';

/// Quality of Service defines the traffic configuration between endpoints. Mandatory to have one marking.
class const QosDefinitionResponse({
  /// Destination IP ranges.
  final pulumi.Input<List<QosIpRangeResponse>?>? destinationIpRanges,

  /// Destination port ranges.
  final pulumi.Input<List<QosPortRangeResponse>?>? destinationPortRanges,

  /// List of markings to be used in the configuration.
  final pulumi.Input<List<int>?>? markings,

  /// RNM supported protocol types.
  final pulumi.Input<String?>? protocol,

  /// Source IP ranges.
  final pulumi.Input<List<QosIpRangeResponse>?>? sourceIpRanges,

  /// Sources port ranges.
  final pulumi.Input<List<QosPortRangeResponse>?>? sourcePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<QosIpRangeResponse>,
            List<Map<String, dynamic>>
          >(
            destinationIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  QosIpRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationPortRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<QosPortRangeResponse>,
            List<Map<String, dynamic>>
          >(
            destinationPortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  QosPortRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'markings': ?markings,
      'protocol': ?protocol,
      'sourceIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<QosIpRangeResponse>,
            List<Map<String, dynamic>>
          >(
            sourceIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  QosIpRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourcePortRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<QosPortRangeResponse>,
            List<Map<String, dynamic>>
          >(
            sourcePortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  QosPortRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationIpRanges: pulumi.decodeOptionalInput(
        map['destinationIpRanges'],
        (value) => pulumi.decodeObjectList(value, QosIpRangeResponse.fromMap),
      ),
      destinationPortRanges: pulumi.decodeOptionalInput(
        map['destinationPortRanges'],
        (value) => pulumi.decodeObjectList(value, QosPortRangeResponse.fromMap),
      ),
      markings: pulumi.decodeOptionalInput(
        map['markings'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      sourceIpRanges: pulumi.decodeOptionalInput(
        map['sourceIpRanges'],
        (value) => pulumi.decodeObjectList(value, QosIpRangeResponse.fromMap),
      ),
      sourcePortRanges: pulumi.decodeOptionalInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeObjectList(value, QosPortRangeResponse.fromMap),
      ),
    );
  }
}
