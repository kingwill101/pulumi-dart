// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_protocol.dart';
import 'application_protocol_version.dart';
import 'listener_conditions.dart';
import 'target_group_health_check.dart';
import 'test_traffic.dart';

class const ApplicationLoadBalancerAttachment({
  /// The name of the container to route traffic to.
  required final pulumi.Input<String> containerName,

  /// The port that the ECS Service receives traffic from the load balancer. This should be the same
  /// port used as the containerPort.
  ///
  /// Valid values between 1 and 65535
  required final pulumi.Input<double> containerPort,

  /// The ARN of the application listener to attach a production forwarding rule to. The listener's
  /// frontend access, certificates, and default action are not modified. Forwarding rules use the
  /// inherited AWS Native provider, whose account and region must match the service's AWS account
  /// and effective region. Configure aws-native:region or pass a matching aws-native provider.
  required final pulumi.Input<String> listenerArn,

  /// Conditions selecting production requests. When omitted, a path rule matches all requests. An
  /// explicitly empty configuration is not allowed.
  ///
  /// Default - Match the path pattern `/*`.
  final pulumi.Input<ListenerConditions?>? match,

  /// The available priority for the production rule, from 1 to 50000.
  ///
  /// If you add multiple load balancer attachments you must ensure the priorities are unique
  required final pulumi.Input<double> priority,

  /// Health checks used by the Load Balancer to determine whether the ECS Service target can receive
  /// traffic.
  ///
  /// Default - HTTP on the target's traffic port, every 30 seconds with a 5-second timeout. Healthy
  /// and unhealthy thresholds are both 3. The default path is `/` with success code `200`, or
  /// `/AWS.ALB/healthcheck` with success code `12` for gRPC.
  final pulumi.Input<TargetGroupHealthCheck?>? targetHealthCheck,

  /// Protocol used for requests from the Load Balancer to the ECS Service target.
  ///
  /// Default - ApplicationProtocol.HTTP
  final pulumi.Input<ApplicationProtocol?>? targetProtocol,

  /// Protocol version used for requests from the load balancer to the ECS Service target. HTTP2 and
  /// GRPC require an HTTPS listener.
  ///
  /// Default - ApplicationProtocolVersion.HTTP1
  final pulumi.Input<ApplicationProtocolVersion?>? targetProtocolVersion,

  /// Routing for validating a new revision before production traffic shifts. Requires blue/green,
  /// canary, or linear deployments. Omitted means no test route.
  final pulumi.Input<TestTraffic?>? testTraffic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'containerPort': containerPort,
      'listenerArn': listenerArn,
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerConditions,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'priority': priority,
      'targetHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            TargetGroupHealthCheck,
            Map<String, dynamic>
          >(targetHealthCheck, (value) => value.toMap()),
      'targetProtocol':
          ?pulumi.Input.mapOptionalInputValue<ApplicationProtocol, String>(
            targetProtocol,
            (value) => value.wireValue,
          ),
      'targetProtocolVersion':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationProtocolVersion,
            String
          >(targetProtocolVersion, (value) => value.wireValue),
      'testTraffic':
          ?pulumi.Input.mapOptionalInputValue<
            TestTraffic,
            Map<String, dynamic>
          >(testTraffic, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      containerPort: pulumi.decodeInput(
        map['containerPort'],
        pulumi.decodeNumber,
      ),
      listenerArn: pulumi.decodeInput(map['listenerArn'], pulumi.decodeString),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        ListenerConditions.fromMap,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeNumber),
      targetHealthCheck: pulumi.decodeOptionalObjectInput(
        map['targetHealthCheck'],
        TargetGroupHealthCheck.fromMap,
      ),
      targetProtocol: pulumi.decodeEnumOptionalInput(
        map['targetProtocol'],
        ApplicationProtocol.fromValue,
      ),
      targetProtocolVersion: pulumi.decodeEnumOptionalInput(
        map['targetProtocolVersion'],
        ApplicationProtocolVersion.fromValue,
      ),
      testTraffic: pulumi.decodeOptionalObjectInput(
        map['testTraffic'],
        TestTraffic.fromMap,
      ),
    );
  }
}
