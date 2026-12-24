// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'qos_ip_range.dart';
import 'qos_port_range.dart';

/// Quality of Service defines the traffic configuration between endpoints. Mandatory to have one marking.
class const QosDefinition({
  /// Destination IP ranges.
  final pulumi.Input<List<QosIpRange>?>? destinationIpRanges,

  /// Destination port ranges.
  final pulumi.Input<List<QosPortRange>?>? destinationPortRanges,

  /// List of markings to be used in the configuration.
  final pulumi.Input<List<int>?>? markings,

  /// RNM supported protocol types.
  final pulumi.Input<dynamic>? protocol,

  /// Source IP ranges.
  final pulumi.Input<List<QosIpRange>?>? sourceIpRanges,

  /// Sources port ranges.
  final pulumi.Input<List<QosPortRange>?>? sourcePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<QosIpRange>,
            List<Map<String, dynamic>>
          >(
            destinationIpRanges,
            (value) =>
                pulumi.Input.encodeList<QosIpRange, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'destinationPortRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<QosPortRange>,
            List<Map<String, dynamic>>
          >(
            destinationPortRanges,
            (value) =>
                pulumi.Input.encodeList<QosPortRange, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'markings': ?markings,
      'protocol': ?protocol,
      'sourceIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<QosIpRange>,
            List<Map<String, dynamic>>
          >(
            sourceIpRanges,
            (value) =>
                pulumi.Input.encodeList<QosIpRange, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sourcePortRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<QosPortRange>,
            List<Map<String, dynamic>>
          >(
            sourcePortRanges,
            (value) =>
                pulumi.Input.encodeList<QosPortRange, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationIpRanges: pulumi.decodeOptionalInput(
        map['destinationIpRanges'],
        (value) => pulumi.decodeObjectList(value, QosIpRange.fromMap),
      ),
      destinationPortRanges: pulumi.decodeOptionalInput(
        map['destinationPortRanges'],
        (value) => pulumi.decodeObjectList(value, QosPortRange.fromMap),
      ),
      markings: pulumi.decodeOptionalInput(
        map['markings'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      sourceIpRanges: pulumi.decodeOptionalInput(
        map['sourceIpRanges'],
        (value) => pulumi.decodeObjectList(value, QosIpRange.fromMap),
      ),
      sourcePortRanges: pulumi.decodeOptionalInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeObjectList(value, QosPortRange.fromMap),
      ),
    );
  }
}
