// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_path_filter.dart';
import 'get_network_insights_path_filter_at_destination.dart';
import 'get_network_insights_path_filter_at_source.dart';

/// Result data returned by getNetworkInsightsPath.
class const GetNetworkInsightsPathResult({
  /// ARN of the selected Network Insights Path.
  final String? arn,

  /// AWS resource that is the destination of the path.
  final String? destination,

  /// ARN of the destination.
  final String? destinationArn,

  /// IP address of the AWS resource that is the destination of the path.
  final String? destinationIp,

  /// Destination port.
  final int? destinationPort,

  /// Filters of the network paths at the destination.
  final List<GetNetworkInsightsPathFilterAtDestination>? filterAtDestinations,

  /// Filters of the network paths at the source.
  final List<GetNetworkInsightsPathFilterAtSource>? filterAtSources,
  final List<GetNetworkInsightsPathFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? networkInsightsPathId,

  /// Protocol.
  final String? protocol,
  final String? region,

  /// AWS resource that is the source of the path.
  final String? source,

  /// ARN of the source.
  final String? sourceArn,

  /// IP address of the AWS resource that is the source of the path.
  final String? sourceIp,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'destination': ?destination,
      'destinationArn': ?destinationArn,
      'destinationIp': ?destinationIp,
      'destinationPort': ?destinationPort,
      'filterAtDestinations': ?switch (filterAtDestinations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInsightsPathFilterAtDestination,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filterAtSources': ?switch (filterAtSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInsightsPathFilterAtSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInsightsPathFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'networkInsightsPathId': ?networkInsightsPathId,
      'protocol': ?protocol,
      'region': ?region,
      'source': ?source,
      'sourceArn': ?sourceArn,
      'sourceIp': ?sourceIp,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      destination: pulumi.decodeOptional(
        map['destination'],
        pulumi.decodeString,
      ),
      destinationArn: pulumi.decodeOptional(
        map['destinationArn'],
        pulumi.decodeString,
      ),
      destinationIp: pulumi.decodeOptional(
        map['destinationIp'],
        pulumi.decodeString,
      ),
      destinationPort: pulumi.decodeOptional(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      filterAtDestinations: pulumi.decodeOptional(
        map['filterAtDestinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsPathFilterAtDestination.fromMap,
        ),
      ),
      filterAtSources: pulumi.decodeOptional(
        map['filterAtSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsPathFilterAtSource.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsPathFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      networkInsightsPathId: pulumi.decodeOptional(
        map['networkInsightsPathId'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      sourceArn: pulumi.decodeOptional(map['sourceArn'], pulumi.decodeString),
      sourceIp: pulumi.decodeOptional(map['sourceIp'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
