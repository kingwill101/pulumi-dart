// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_response_vpcaccess_v1beta1.dart';

/// Result data returned by getConnector.
class const GetConnectorVpcaccessV1beta1Result({
  /// List of projects using the connector.
  final List<String>? connectedProjects,

  /// The range of internal addresses that follows RFC 4632 notation. Example: `10.132.0.0/28`.
  final String? ipCidrRange,

  /// Machine type of VM Instance underlying connector. Default is e2-micro
  final String? machineType,

  /// Maximum value of instances in autoscaling group underlying the connector.
  final int? maxInstances,

  /// Maximum throughput of the connector in Mbps. Default is 300, max is 1000. If both max-throughput and max-instances are provided, max-instances takes precedence over max-throughput.
  final int? maxThroughput,

  /// Minimum value of instances in autoscaling group underlying the connector.
  final int? minInstances,

  /// Minimum throughput of the connector in Mbps. Default and min is 200. If both min-throughput and min-instances are provided, min-instances takes precedence over min-throughput.
  final int? minThroughput,

  /// The resource name in the format `projects/*/locations/*/connectors/*`.
  final String? name,

  /// Name of a VPC network.
  final String? network,

  /// State of the VPC access connector.
  final String? state,

  /// The subnet in which to house the VPC Access Connector.
  final SubnetResponseVpcaccessV1beta1? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedProjects': ?connectedProjects,
      'ipCidrRange': ?ipCidrRange,
      'machineType': ?machineType,
      'maxInstances': ?maxInstances,
      'maxThroughput': ?maxThroughput,
      'minInstances': ?minInstances,
      'minThroughput': ?minThroughput,
      'name': ?name,
      'network': ?network,
      'state': ?state,
      'subnet': ?subnet?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedProjects: pulumi.decodeOptional(
        map['connectedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subnet: pulumi.decodeNullableObject(
        map['subnet'],
        SubnetResponseVpcaccessV1beta1.fromMap,
      ),
    );
  }
}
