// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'matcher_response.dart';
import 'tag_response.dart';
import 'target_description_response.dart';
import 'target_group_attribute_response.dart';

/// Definition of awsElasticLoadBalancingV2TargetGroup
class const AwsElasticLoadBalancingV2TargetGroupPropertiesResponse({
  /// Indicates whether health checks are enabled. If the target type is lambda, health checks are disabled by default but can be enabled. If the target type is instance, ip, or alb, health checks are always enabled and cannot be disabled.
  final pulumi.Input<bool?>? healthCheckEnabled,

  /// The approximate amount of time, in seconds, between health checks of an individual target.
  final pulumi.Input<int?>? healthCheckIntervalSeconds,

  /// [HTTP/HTTPS health checks] The destination for health checks on the targets. [HTTP1 or HTTP2 protocol version] The ping path. The default is /. [GRPC protocol version] The path of a custom health check method with the format /package.service/method. The default is /AWS.ALB/healthcheck.
  final pulumi.Input<String?>? healthCheckPath,

  /// The port the load balancer uses when performing health checks on targets.
  final pulumi.Input<String?>? healthCheckPort,

  /// The protocol the load balancer uses when performing health checks on targets.
  final pulumi.Input<String?>? healthCheckProtocol,

  /// The amount of time, in seconds, during which no response from a target means a failed health check.
  final pulumi.Input<int?>? healthCheckTimeoutSeconds,

  /// The number of consecutive health checks successes required before considering an unhealthy target healthy.
  final pulumi.Input<int?>? healthyThresholdCount,

  /// The type of IP address used for this target group. The possible values are ipv4 and ipv6.
  final pulumi.Input<String?>? ipAddressType,

  /// The Amazon Resource Names (ARNs) of the load balancers that route traffic to this target group.
  final pulumi.Input<List<String>?>? loadBalancerArns,

  /// [HTTP/HTTPS health checks] The HTTP or gRPC codes to use when checking for a successful response from a target.
  final pulumi.Input<MatcherResponse?>? matcher,

  /// The name of the target group.
  final pulumi.Input<String?>? name,

  /// The port on which the targets receive traffic. This port is used unless you specify a port override when registering the target. If the target is a Lambda function, this parameter does not apply. If the protocol is GENEVE, the supported port is 6081.
  final pulumi.Input<int?>? port,

  /// The protocol to use for routing traffic to the targets.
  final pulumi.Input<String?>? protocol,

  /// [HTTP/HTTPS protocol] The protocol version. The possible values are GRPC, HTTP1, and HTTP2.
  final pulumi.Input<String?>? protocolVersion,

  /// The tags.
  final pulumi.Input<List<TagResponse>?>? tags,

  /// The ARN of the Target Group
  final pulumi.Input<String?>? targetGroupArn,

  /// The attributes.
  final pulumi.Input<List<TargetGroupAttributeResponse>?>?
  targetGroupAttributes,

  /// The full name of the target group.
  final pulumi.Input<String?>? targetGroupFullName,

  /// The name of the target group.
  final pulumi.Input<String?>? targetGroupName,

  /// The type of target that you must specify when registering targets with this target group. You can't specify targets for a target group using more than one target type.
  final pulumi.Input<String?>? targetType,

  /// The targets.
  final pulumi.Input<List<TargetDescriptionResponse>?>? targets,

  /// The number of consecutive health check failures required before considering a target unhealthy.
  final pulumi.Input<int?>? unhealthyThresholdCount,

  /// The identifier of the virtual private cloud (VPC). If the target is a Lambda function, this parameter does not apply.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckEnabled': ?healthCheckEnabled,
      'healthCheckIntervalSeconds': ?healthCheckIntervalSeconds,
      'healthCheckPath': ?healthCheckPath,
      'healthCheckPort': ?healthCheckPort,
      'healthCheckProtocol': ?healthCheckProtocol,
      'healthCheckTimeoutSeconds': ?healthCheckTimeoutSeconds,
      'healthyThresholdCount': ?healthyThresholdCount,
      'ipAddressType': ?ipAddressType,
      'loadBalancerArns': ?loadBalancerArns,
      'matcher':
          ?pulumi.Input.mapOptionalInputValue<
            MatcherResponse,
            Map<String, dynamic>
          >(matcher, (value) => value.toMap()),
      'name': ?name,
      'port': ?port,
      'protocol': ?protocol,
      'protocolVersion': ?protocolVersion,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'targetGroupArn': ?targetGroupArn,
      'targetGroupAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetGroupAttributeResponse>,
            List<Map<String, dynamic>>
          >(
            targetGroupAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  TargetGroupAttributeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetGroupFullName': ?targetGroupFullName,
      'targetGroupName': ?targetGroupName,
      'targetType': ?targetType,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetDescriptionResponse>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  TargetDescriptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'unhealthyThresholdCount': ?unhealthyThresholdCount,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckEnabled: pulumi.decodeOptionalInput(
        map['healthCheckEnabled'],
        pulumi.decodeBool,
      ),
      healthCheckIntervalSeconds: pulumi.decodeOptionalInput(
        map['healthCheckIntervalSeconds'],
        pulumi.decodeInt,
      ),
      healthCheckPath: pulumi.decodeOptionalInput(
        map['healthCheckPath'],
        pulumi.decodeString,
      ),
      healthCheckPort: pulumi.decodeOptionalInput(
        map['healthCheckPort'],
        pulumi.decodeString,
      ),
      healthCheckProtocol: pulumi.decodeOptionalInput(
        map['healthCheckProtocol'],
        pulumi.decodeString,
      ),
      healthCheckTimeoutSeconds: pulumi.decodeOptionalInput(
        map['healthCheckTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      healthyThresholdCount: pulumi.decodeOptionalInput(
        map['healthyThresholdCount'],
        pulumi.decodeInt,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      loadBalancerArns: pulumi.decodeOptionalInput(
        map['loadBalancerArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matcher: pulumi.decodeOptionalObjectInput(
        map['matcher'],
        MatcherResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      protocolVersion: pulumi.decodeOptionalInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      targetGroupArn: pulumi.decodeOptionalInput(
        map['targetGroupArn'],
        pulumi.decodeString,
      ),
      targetGroupAttributes: pulumi.decodeOptionalInput(
        map['targetGroupAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          TargetGroupAttributeResponse.fromMap,
        ),
      ),
      targetGroupFullName: pulumi.decodeOptionalInput(
        map['targetGroupFullName'],
        pulumi.decodeString,
      ),
      targetGroupName: pulumi.decodeOptionalInput(
        map['targetGroupName'],
        pulumi.decodeString,
      ),
      targetType: pulumi.decodeOptionalInput(
        map['targetType'],
        pulumi.decodeString,
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) =>
            pulumi.decodeObjectList(value, TargetDescriptionResponse.fromMap),
      ),
      unhealthyThresholdCount: pulumi.decodeOptionalInput(
        map['unhealthyThresholdCount'],
        pulumi.decodeInt,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
