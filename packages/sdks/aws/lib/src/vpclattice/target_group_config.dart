// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_group_config_health_check.dart';

class const TargetGroupConfig({
  /// Health check configuration. See `healthCheck` Block below.
  final pulumi.Input<TargetGroupConfigHealthCheck?>? healthCheck,

  /// Type of IP address used for the target group. Valid values: `IPV4` or `IPV6`.
  final pulumi.Input<String?>? ipAddressType,

  /// Version of the event structure that the Lambda function receives. Supported only if `type` is `LAMBDA`. Valid values are `V1` or `V2`.
  final pulumi.Input<String?>? lambdaEventStructureVersion,

  /// Port on which the targets are listening.
  final pulumi.Input<int?>? port,

  /// Protocol to use for routing traffic to the targets. Valid values are `HTTP` or `HTTPS`.
  final pulumi.Input<String?>? protocol,

  /// Protocol version. Valid values are `HTTP1`, `HTTP2`, or `GRPC`. Default value is `HTTP1`.
  final pulumi.Input<String?>? protocolVersion,

  /// ID of the VPC.
  final pulumi.Input<String?>? vpcIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            TargetGroupConfigHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'ipAddressType': ?ipAddressType,
      'lambdaEventStructureVersion': ?lambdaEventStructureVersion,
      'port': ?port,
      'protocol': ?protocol,
      'protocolVersion': ?protocolVersion,
      'vpcIdentifier': ?vpcIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheck: pulumi.decodeOptionalObjectInput(
        map['healthCheck'],
        TargetGroupConfigHealthCheck.fromMap,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      lambdaEventStructureVersion: pulumi.decodeOptionalInput(
        map['lambdaEventStructureVersion'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      protocolVersion: pulumi.decodeOptionalInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      vpcIdentifier: pulumi.decodeOptionalInput(
        map['vpcIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
