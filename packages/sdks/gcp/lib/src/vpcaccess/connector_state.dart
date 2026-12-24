// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_subnet.dart';

/// Input properties used for looking up and filtering Connector resources.
class const ConnectorState({
  /// List of projects using the connector.
  final pulumi.Input<List<String>?>? connectedProjects,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The range of internal addresses that follows RFC 4632 notation. Example: `10.132.0.0/28`.
  final pulumi.Input<String?>? ipCidrRange,

  /// Machine type of VM Instance underlying connector. Default is e2-micro
  final pulumi.Input<String?>? machineType,

  /// Maximum value of instances in autoscaling group underlying the connector. Value must be between 3 and 10, inclusive. Must be
  /// higher than the value specified by min_instances. Required alongside `minInstances` if not using `minThroughput`/`maxThroughput`.
  final pulumi.Input<int?>? maxInstances,

  /// Maximum throughput of the connector in Mbps, must be greater than `minThroughput`. Default is 300. Refers to the expected throughput
  /// when using an e2-micro machine type. Value must be a multiple of 100 from 300 through 1000. Must be higher than the value specified by
  /// min_throughput. Only one of `maxThroughput` and `maxInstances` can be specified. The use of maxThroughput is discouraged in favor of max_instances.
  final pulumi.Input<int?>? maxThroughput,

  /// Minimum value of instances in autoscaling group underlying the connector. Value must be between 2 and 9, inclusive. Must be
  /// lower than the value specified by max_instances. Required alongside `maxInstances` if not using `minThroughput`/`maxThroughput`.
  final pulumi.Input<int?>? minInstances,

  /// Minimum throughput of the connector in Mbps. Default and min is 200. Refers to the expected throughput when using an e2-micro machine type.
  /// Value must be a multiple of 100 from 200 through 900. Must be lower than the value specified by max_throughput.
  /// Only one of `minThroughput` and `minInstances` can be specified. The use of minThroughput is discouraged in favor of min_instances.
  final pulumi.Input<int?>? minThroughput,

  /// The name of the resource (Max 25 characters).
  final pulumi.Input<String?>? name,

  /// Name or selfLink of the VPC network. Required if `ipCidrRange` is set.
  final pulumi.Input<String?>? network,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Region where the VPC Access connector resides. If it is not provided, the provider region is used.
  final pulumi.Input<String?>? region,

  /// The fully qualified name of this VPC connector
  final pulumi.Input<String?>? selfLink,

  /// State of the VPC access connector.
  final pulumi.Input<String?>? state,

  /// The subnet in which to house the connector
  /// Structure is documented below.
  final pulumi.Input<ConnectorSubnet?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedProjects': ?connectedProjects,
      'deletionPolicy': ?deletionPolicy,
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
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorSubnet,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedProjects: pulumi.decodeOptionalInput(
        map['connectedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      ipCidrRange: pulumi.decodeOptionalInput(
        map['ipCidrRange'],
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        ConnectorSubnet.fromMap,
      ),
    );
  }
}
