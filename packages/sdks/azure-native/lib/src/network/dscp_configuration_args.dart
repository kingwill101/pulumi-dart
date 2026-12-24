// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'qos_definition.dart';
import 'qos_ip_range.dart';
import 'qos_port_range.dart';

/// {@template pulumi_network_dscp_configuration_args_doc}
/// The set of arguments for DscpConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_dscp_configuration_args_doc}
class const DscpConfigurationArgs({
  /// Destination IP ranges.
  final pulumi.Input<List<QosIpRange>?>? destinationIpRanges,

  /// Destination port ranges.
  final pulumi.Input<List<QosPortRange>?>? destinationPortRanges,

  /// The name of the resource.
  final pulumi.Input<String?>? dscpConfigurationName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// List of markings to be used in the configuration.
  final pulumi.Input<List<int>?>? markings,

  /// RNM supported protocol types.
  final pulumi.Input<dynamic>? protocol,

  /// QoS object definitions
  final pulumi.Input<List<QosDefinition>?>? qosDefinitionCollection,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Source IP ranges.
  final pulumi.Input<List<QosIpRange>?>? sourceIpRanges,

  /// Sources port ranges.
  final pulumi.Input<List<QosPortRange>?>? sourcePortRanges,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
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
      'dscpConfigurationName': ?dscpConfigurationName,
      'id': ?id,
      'location': ?location,
      'markings': ?markings,
      'protocol': ?protocol,
      'qosDefinitionCollection':
          ?pulumi.Input.mapOptionalInputValue<
            List<QosDefinition>,
            List<Map<String, dynamic>>
          >(
            qosDefinitionCollection,
            (value) =>
                pulumi.Input.encodeList<QosDefinition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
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
      'tags': ?tags,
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
      dscpConfigurationName: pulumi.decodeOptionalInput(
        map['dscpConfigurationName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      markings: pulumi.decodeOptionalInput(
        map['markings'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      qosDefinitionCollection: pulumi.decodeOptionalInput(
        map['qosDefinitionCollection'],
        (value) => pulumi.decodeObjectList(value, QosDefinition.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceIpRanges: pulumi.decodeOptionalInput(
        map['sourceIpRanges'],
        (value) => pulumi.decodeObjectList(value, QosIpRange.fromMap),
      ),
      sourcePortRanges: pulumi.decodeOptionalInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeObjectList(value, QosPortRange.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
