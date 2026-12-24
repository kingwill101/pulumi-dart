// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_group_health_check.dart';
import 'target_group_stickiness.dart';
import 'target_group_target_failover.dart';
import 'target_group_target_group_health.dart';
import 'target_group_target_health_state.dart';

/// Input properties used for looking up and filtering TargetGroup resources.
class const TargetGroupState({
  /// ARN of the Target Group (matches `id`).
  final pulumi.Input<String?>? arn,

  /// ARN suffix for use with CloudWatch Metrics.
  final pulumi.Input<String?>? arnSuffix,

  /// Whether to terminate connections at the end of the deregistration timeout on Network Load Balancers. See [doc](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-target-groups.html#deregistration-delay) for more information. Default is `false`.
  final pulumi.Input<bool?>? connectionTermination,

  /// Amount time for Elastic Load Balancing to wait before changing the state of a deregistering target from draining to unused. The range is 0-3600 seconds. The default value is 300 seconds.
  final pulumi.Input<int?>? deregistrationDelay,

  /// Health Check configuration block. Detailed below.
  final pulumi.Input<TargetGroupHealthCheck?>? healthCheck,

  /// The type of IP addresses used by the target group, only supported when target type is set to `ip`. Possible values are `ipv4` or `ipv6`.
  final pulumi.Input<String?>? ipAddressType,

  /// Whether the request and response headers exchanged between the load balancer and the Lambda function include arrays of values or strings. Only applies when `targetType` is `lambda`. Default is `false`.
  final pulumi.Input<bool?>? lambdaMultiValueHeadersEnabled,

  /// ARNs of the Load Balancers associated with the Target Group.
  final pulumi.Input<List<String>?>? loadBalancerArns,

  /// Determines how the load balancer selects targets when routing requests. Only applicable for Application Load Balancer Target Groups. The value is `roundRobin`, `leastOutstandingRequests`, or `weightedRandom`. The default is `roundRobin`.
  final pulumi.Input<String?>? loadBalancingAlgorithmType,

  /// Determines whether to enable target anomaly mitigation.  Target anomaly mitigation is only supported by the `weightedRandom` load balancing algorithm type.  See [doc](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-target-groups.html#automatic-target-weights) for more information.  The value is `"on"` or `"off"`. The default is `"off"`.
  final pulumi.Input<String?>? loadBalancingAnomalyMitigation,

  /// Indicates whether cross zone load balancing is enabled. The value is `"true"`, `"false"` or `"useLoadBalancerConfiguration"`. The default is `"useLoadBalancerConfiguration"`.
  final pulumi.Input<String?>? loadBalancingCrossZoneEnabled,

  /// Name of the target group. If omitted, this provider will assign a random, unique name. This name must be unique per region per account, can have a maximum of 32 characters, must contain only alphanumeric characters or hyphens, and must not begin or end with a hyphen.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`. Cannot be longer than 6 characters.
  final pulumi.Input<String?>? namePrefix,

  /// Port on which targets receive traffic, unless overridden when registering a specific target. Required when `targetType` is `instance`, `ip` or `alb`. Does not apply when `targetType` is `lambda`.
  final pulumi.Input<int?>? port,

  /// Whether client IP preservation is enabled. See [doc](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-target-groups.html#client-ip-preservation) for more information.
  final pulumi.Input<String?>? preserveClientIp,

  /// Protocol to use for routing traffic to the targets.
  /// Should be one of `GENEVE`, `HTTP`, `HTTPS`, `TCP`, `TCP_UDP`, `TLS`, `UDP`, `QUIC`, or `TCP_QUIC`.
  /// Required when `targetType` is `instance`, `ip`, or `alb`.
  /// Does not apply when `targetType` is `lambda`.
  final pulumi.Input<String?>? protocol,

  /// Only applicable when `protocol` is `HTTP` or `HTTPS`. The protocol version. Specify `GRPC` to send requests to targets using gRPC. Specify `HTTP2` to send requests to targets using HTTP/2. The default is `HTTP1`, which sends requests to targets using HTTP/1.1
  final pulumi.Input<String?>? protocolVersion,

  /// Whether to enable support for proxy protocol v2 on Network Load Balancers. See [doc](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-target-groups.html#proxy-protocol) for more information. Default is `false`.
  final pulumi.Input<bool?>? proxyProtocolV2,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Amount time for targets to warm up before the load balancer sends them a full share of requests. The range is 30-900 seconds or 0 to disable. The default value is 0 seconds.
  final pulumi.Input<int?>? slowStart,

  /// Stickiness configuration block. Detailed below.
  final pulumi.Input<TargetGroupStickiness?>? stickiness,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Port on which the target control agent and application load balancer exchange management traffic for the target optimizer feature. Only applicable for Application Load Balancer target groups when `targetType` is `instance` or `ip`.
  final pulumi.Input<int?>? targetControlPort,

  /// Target failover block. Only applicable for Gateway Load Balancer target groups. See targetFailover for more information.
  final pulumi.Input<List<TargetGroupTargetFailover>?>? targetFailovers,

  /// Target health requirements block. See targetGroupHealth for more information.
  final pulumi.Input<TargetGroupTargetGroupHealth?>? targetGroupHealth,

  /// Target health state block. Only applicable for Network Load Balancer target groups when `protocol` is `TCP` or `TLS`. See targetHealthState for more information.
  final pulumi.Input<List<TargetGroupTargetHealthState>?>? targetHealthStates,

  /// Type of target that you must specify when registering targets with this target group.
  /// See [doc](https://docs.aws.amazon.com/elasticloadbalancing/latest/APIReference/API_CreateTargetGroup.html) for supported values.
  /// The default is `instance`.
  ///
  /// Note that you can't specify targets for a target group using both instance IDs and IP addresses.
  ///
  /// If the target type is `ip`, specify IP addresses from the subnets of the VPC for the target group, the RFC 1918 range (10.0.0.0/8, 172.16.0.0/12, and 192.168.0.0/16), and the RFC 6598 range (100.64.0.0/10). You can't specify publicly routable IP addresses.
  ///
  /// Network Load Balancers do not support the `lambda` target type.
  ///
  /// Application Load Balancers do not support the `alb` target type.
  final pulumi.Input<String?>? targetType,

  /// Identifier of the VPC in which to create the target group. Required when `targetType` is `instance`, `ip` or `alb`. Does not apply when `targetType` is `lambda`.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'arnSuffix': ?arnSuffix,
      'connectionTermination': ?connectionTermination,
      'deregistrationDelay': ?deregistrationDelay,
      'healthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            TargetGroupHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'ipAddressType': ?ipAddressType,
      'lambdaMultiValueHeadersEnabled': ?lambdaMultiValueHeadersEnabled,
      'loadBalancerArns': ?loadBalancerArns,
      'loadBalancingAlgorithmType': ?loadBalancingAlgorithmType,
      'loadBalancingAnomalyMitigation': ?loadBalancingAnomalyMitigation,
      'loadBalancingCrossZoneEnabled': ?loadBalancingCrossZoneEnabled,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'port': ?port,
      'preserveClientIp': ?preserveClientIp,
      'protocol': ?protocol,
      'protocolVersion': ?protocolVersion,
      'proxyProtocolV2': ?proxyProtocolV2,
      'region': ?region,
      'slowStart': ?slowStart,
      'stickiness':
          ?pulumi.Input.mapOptionalInputValue<
            TargetGroupStickiness,
            Map<String, dynamic>
          >(stickiness, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetControlPort': ?targetControlPort,
      'targetFailovers':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetGroupTargetFailover>,
            List<Map<String, dynamic>>
          >(
            targetFailovers,
            (value) =>
                pulumi.Input.encodeList<
                  TargetGroupTargetFailover,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetGroupHealth':
          ?pulumi.Input.mapOptionalInputValue<
            TargetGroupTargetGroupHealth,
            Map<String, dynamic>
          >(targetGroupHealth, (value) => value.toMap()),
      'targetHealthStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetGroupTargetHealthState>,
            List<Map<String, dynamic>>
          >(
            targetHealthStates,
            (value) =>
                pulumi.Input.encodeList<
                  TargetGroupTargetHealthState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetType': ?targetType,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      arnSuffix: pulumi.decodeOptionalInput(
        map['arnSuffix'],
        pulumi.decodeString,
      ),
      connectionTermination: pulumi.decodeOptionalInput(
        map['connectionTermination'],
        pulumi.decodeBool,
      ),
      deregistrationDelay: pulumi.decodeOptionalInput(
        map['deregistrationDelay'],
        pulumi.decodeInt,
      ),
      healthCheck: pulumi.decodeOptionalObjectInput(
        map['healthCheck'],
        TargetGroupHealthCheck.fromMap,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      lambdaMultiValueHeadersEnabled: pulumi.decodeOptionalInput(
        map['lambdaMultiValueHeadersEnabled'],
        pulumi.decodeBool,
      ),
      loadBalancerArns: pulumi.decodeOptionalInput(
        map['loadBalancerArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancingAlgorithmType: pulumi.decodeOptionalInput(
        map['loadBalancingAlgorithmType'],
        pulumi.decodeString,
      ),
      loadBalancingAnomalyMitigation: pulumi.decodeOptionalInput(
        map['loadBalancingAnomalyMitigation'],
        pulumi.decodeString,
      ),
      loadBalancingCrossZoneEnabled: pulumi.decodeOptionalInput(
        map['loadBalancingCrossZoneEnabled'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      preserveClientIp: pulumi.decodeOptionalInput(
        map['preserveClientIp'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      protocolVersion: pulumi.decodeOptionalInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      proxyProtocolV2: pulumi.decodeOptionalInput(
        map['proxyProtocolV2'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      slowStart: pulumi.decodeOptionalInput(map['slowStart'], pulumi.decodeInt),
      stickiness: pulumi.decodeOptionalObjectInput(
        map['stickiness'],
        TargetGroupStickiness.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetControlPort: pulumi.decodeOptionalInput(
        map['targetControlPort'],
        pulumi.decodeInt,
      ),
      targetFailovers: pulumi.decodeOptionalInput(
        map['targetFailovers'],
        (value) =>
            pulumi.decodeObjectList(value, TargetGroupTargetFailover.fromMap),
      ),
      targetGroupHealth: pulumi.decodeOptionalObjectInput(
        map['targetGroupHealth'],
        TargetGroupTargetGroupHealth.fromMap,
      ),
      targetHealthStates: pulumi.decodeOptionalInput(
        map['targetHealthStates'],
        (value) => pulumi.decodeObjectList(
          value,
          TargetGroupTargetHealthState.fromMap,
        ),
      ),
      targetType: pulumi.decodeOptionalInput(
        map['targetType'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
