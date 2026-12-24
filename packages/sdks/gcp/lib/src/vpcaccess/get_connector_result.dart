// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connector_subnet.dart';

/// Result data returned by getConnector.
class const GetConnectorResult({
  final List<String>? connectedProjects,
  final String? deletionPolicy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipCidrRange,
  final String? machineType,
  final int? maxInstances,
  final int? maxThroughput,
  final int? minInstances,
  final int? minThroughput,
  final String? name,
  final String? network,
  final String? project,
  final String? region,
  final String? selfLink,
  final String? state,
  final List<GetConnectorSubnet>? subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedProjects': ?connectedProjects,
      'deletionPolicy': ?deletionPolicy,
      'id': ?id,
      'ipCidrRange': ?ipCidrRange,
      'machineType': ?machineType,
      'maxInstances': ?maxInstances,
      'maxThroughput': ?maxThroughput,
      'minInstances': ?minInstances,
      'minThroughput': ?minThroughput,
      'name': ?name,
      'network': ?network,
      'project': ?project,
      'region': ?region,
      'selfLink': ?selfLink,
      'state': ?state,
      'subnets': ?switch (subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetConnectorSubnet, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedProjects: pulumi.decodeOptional(
        map['connectedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipCidrRange: pulumi.decodeOptional(
        map['ipCidrRange'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeOptional(
        map['machineType'],
        pulumi.decodeString,
      ),
      maxInstances: pulumi.decodeOptional(
        map['maxInstances'],
        pulumi.decodeInt,
      ),
      maxThroughput: pulumi.decodeOptional(
        map['maxThroughput'],
        pulumi.decodeInt,
      ),
      minInstances: pulumi.decodeOptional(
        map['minInstances'],
        pulumi.decodeInt,
      ),
      minThroughput: pulumi.decodeOptional(
        map['minThroughput'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, GetConnectorSubnet.fromMap),
      ),
    );
  }
}
