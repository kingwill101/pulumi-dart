// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_tap_properties_destinations.dart';

/// {@template pulumi_managednetworkfabric_network_tap_args_doc}
/// The set of arguments for NetworkTap.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_network_tap_args_doc}
class NetworkTapArgs {
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation;

  /// List of destinations to send the filter traffic.
  final pulumi.Input<List<NetworkTapPropertiesDestinations>> destinations;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// ARM resource ID of the Network Packet Broker.
  final pulumi.Input<String> networkPacketBrokerId;

  /// Name of the Network Tap.
  final pulumi.Input<String?>? networkTapName;

  /// Polling type.
  final pulumi.Input<dynamic>? pollingType;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [NetworkTapArgs].
  /// [annotation] Switch configuration description.
  /// [destinations] List of destinations to send the filter traffic.
  /// [location] The geo-location where the resource lives
  /// [networkPacketBrokerId] ARM resource ID of the Network Packet Broker.
  /// [networkTapName] Name of the Network Tap.
  /// [pollingType] Polling type.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  new({
    this.annotation,
    required this.destinations,
    this.location,
    required this.networkPacketBrokerId,
    this.networkTapName,
    pulumi.Input<dynamic>? pollingType,
    required this.resourceGroupName,
    this.tags,
  }) : pollingType = pollingType ?? pulumi.Input.fromValue('Pull');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'destinations':
          pulumi.Input.mapInputValue<
            List<NetworkTapPropertiesDestinations>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkTapPropertiesDestinations,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'networkPacketBrokerId': networkPacketBrokerId,
      'networkTapName': ?networkTapName,
      'pollingType': ?pollingType,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkTapPropertiesDestinations.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkPacketBrokerId: pulumi.decodeInput(
        map['networkPacketBrokerId'],
        pulumi.decodeString,
      ),
      networkTapName: pulumi.decodeOptionalInput(
        map['networkTapName'],
        pulumi.decodeString,
      ),
      pollingType: pulumi.decodeOptionalInput(
        map['pollingType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
