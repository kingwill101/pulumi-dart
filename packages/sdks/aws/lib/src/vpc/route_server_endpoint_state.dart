// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_server_endpoint_timeouts.dart';

/// Input properties used for looking up and filtering RouteServerEndpoint resources.
class const RouteServerEndpointState({
  /// ARN of the route server endpoint.
  final pulumi.Input<String?>? arn,

  /// IP address of the Elastic network interface for the endpoint.
  final pulumi.Input<String?>? eniAddress,

  /// ID of the Elastic network interface for the endpoint.
  final pulumi.Input<String?>? eniId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique identifier of the route server endpoint.
  final pulumi.Input<String?>? routeServerEndpointId,

  /// ID of the route server for which to create an endpoint.
  final pulumi.Input<String?>? routeServerId,

  /// ID of the subnet in which to create the route server endpoint.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? subnetId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<RouteServerEndpointTimeouts?>? timeouts,

  /// ID of the VPC containing the endpoint.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'eniAddress': ?eniAddress,
      'eniId': ?eniId,
      'region': ?region,
      'routeServerEndpointId': ?routeServerEndpointId,
      'routeServerId': ?routeServerId,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RouteServerEndpointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      eniAddress: pulumi.decodeOptionalInput(
        map['eniAddress'],
        pulumi.decodeString,
      ),
      eniId: pulumi.decodeOptionalInput(map['eniId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeServerEndpointId: pulumi.decodeOptionalInput(
        map['routeServerEndpointId'],
        pulumi.decodeString,
      ),
      routeServerId: pulumi.decodeOptionalInput(
        map['routeServerId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RouteServerEndpointTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
