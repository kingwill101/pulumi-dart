// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_vpcaccess_v1beta1.dart';

/// {@template pulumi_vpcaccess_v1beta1_connector_vpcaccess_v1beta1_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_vpcaccess_v1beta1_connector_vpcaccess_v1beta1_args_doc}
class const ConnectorVpcaccessV1beta1Args({
  /// Required. The ID to use for this connector.
  required final pulumi.Input<String> connectorId,

  /// The range of internal addresses that follows RFC 4632 notation. Example: `10.132.0.0/28`.
  final pulumi.Input<String?>? ipCidrRange,
  final pulumi.Input<String?>? location,

  /// Machine type of VM Instance underlying connector. Default is e2-micro
  final pulumi.Input<String?>? machineType,

  /// Maximum value of instances in autoscaling group underlying the connector.
  final pulumi.Input<int?>? maxInstances,

  /// Maximum throughput of the connector in Mbps. Default is 300, max is 1000. If both max-throughput and max-instances are provided, max-instances takes precedence over max-throughput.
  final pulumi.Input<int?>? maxThroughput,

  /// Minimum value of instances in autoscaling group underlying the connector.
  final pulumi.Input<int?>? minInstances,

  /// Minimum throughput of the connector in Mbps. Default and min is 200. If both min-throughput and min-instances are provided, min-instances takes precedence over min-throughput.
  final pulumi.Input<int?>? minThroughput,

  /// The resource name in the format `projects/*/locations/*/connectors/*`.
  final pulumi.Input<String?>? name,

  /// Name of a VPC network.
  final pulumi.Input<String?>? network,
  final pulumi.Input<String?>? project,

  /// The subnet in which to house the VPC Access Connector.
  final pulumi.Input<SubnetVpcaccessV1beta1?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorId': connectorId,
      'ipCidrRange': ?ipCidrRange,
      'location': ?location,
      'machineType': ?machineType,
      'maxInstances': ?maxInstances,
      'maxThroughput': ?maxThroughput,
      'minInstances': ?minInstances,
      'minThroughput': ?minThroughput,
      'name': ?name,
      'network': ?network,
      'project': ?project,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetVpcaccessV1beta1,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorId: pulumi.decodeInput(map['connectorId'], pulumi.decodeString),
      ipCidrRange: pulumi.decodeOptionalInput(
        map['ipCidrRange'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      maxInstances: pulumi.decodeOptionalInput(
        map['maxInstances'],
        pulumi.decodeInt,
      ),
      maxThroughput: pulumi.decodeOptionalInput(
        map['maxThroughput'],
        pulumi.decodeInt,
      ),
      minInstances: pulumi.decodeOptionalInput(
        map['minInstances'],
        pulumi.decodeInt,
      ),
      minThroughput: pulumi.decodeOptionalInput(
        map['minThroughput'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetVpcaccessV1beta1.fromMap,
      ),
    );
  }
}
