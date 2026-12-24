// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_group_endpoint_configuration.dart';
import 'endpoint_group_port_override.dart';

/// Input properties used for looking up and filtering EndpointGroup resources.
class const EndpointGroupState({
  /// ARN of the endpoint group.
  final pulumi.Input<String?>? arn,

  /// Endpoint objects. See `endpointConfiguration` below.
  final pulumi.Input<List<EndpointGroupEndpointConfiguration>?>?
  endpointConfigurations,

  /// AWS Region where the endpoint group is located.
  final pulumi.Input<String?>? endpointGroupRegion,

  /// Time—10 seconds or 30 seconds—between each health check for an endpoint. The default value is 30.
  final pulumi.Input<int?>? healthCheckIntervalSeconds,

  /// If the protocol is HTTP/S, then this specifies the path that is the destination for health check targets. The default value is slash (`/`). the provider will only perform drift detection of its value when present in a configuration.
  final pulumi.Input<String?>? healthCheckPath,

  /// Port that AWS Global Accelerator uses to check the health of endpoints that are part of this endpoint group. The default port is the listener port that this endpoint group is associated with. If listener port is a list of ports, Global Accelerator uses the first port in the list.   the provider will only perform drift detection of its value when present in a configuration.
  final pulumi.Input<int?>? healthCheckPort,

  /// Protocol that AWS Global Accelerator uses to check the health of endpoints that are part of this endpoint group. The default value is TCP.
  final pulumi.Input<String?>? healthCheckProtocol,

  /// ARN of the listener.
  final pulumi.Input<String?>? listenerArn,

  /// Override specific listener ports used to route traffic to endpoints that are part of this endpoint group. See `portOverride` below.
  final pulumi.Input<List<EndpointGroupPortOverride>?>? portOverrides,

  /// Number of consecutive health checks required to set the state of a healthy endpoint to unhealthy, or to set an unhealthy endpoint to healthy. The default value is 3.
  final pulumi.Input<int?>? thresholdCount,

  /// Percentage of traffic to send to an AWS Region. Additional traffic is distributed to other endpoint groups for this listener. The default value is 100.
  final pulumi.Input<double?>? trafficDialPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'endpointConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointGroupEndpointConfiguration>,
            List<Map<String, dynamic>>
          >(
            endpointConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointGroupEndpointConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endpointGroupRegion': ?endpointGroupRegion,
      'healthCheckIntervalSeconds': ?healthCheckIntervalSeconds,
      'healthCheckPath': ?healthCheckPath,
      'healthCheckPort': ?healthCheckPort,
      'healthCheckProtocol': ?healthCheckProtocol,
      'listenerArn': ?listenerArn,
      'portOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointGroupPortOverride>,
            List<Map<String, dynamic>>
          >(
            portOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointGroupPortOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'thresholdCount': ?thresholdCount,
      'trafficDialPercentage': ?trafficDialPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      endpointConfigurations: pulumi.decodeOptionalInput(
        map['endpointConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointGroupEndpointConfiguration.fromMap,
        ),
      ),
      endpointGroupRegion: pulumi.decodeOptionalInput(
        map['endpointGroupRegion'],
        pulumi.decodeString,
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
        pulumi.decodeInt,
      ),
      healthCheckProtocol: pulumi.decodeOptionalInput(
        map['healthCheckProtocol'],
        pulumi.decodeString,
      ),
      listenerArn: pulumi.decodeOptionalInput(
        map['listenerArn'],
        pulumi.decodeString,
      ),
      portOverrides: pulumi.decodeOptionalInput(
        map['portOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, EndpointGroupPortOverride.fromMap),
      ),
      thresholdCount: pulumi.decodeOptionalInput(
        map['thresholdCount'],
        pulumi.decodeInt,
      ),
      trafficDialPercentage: pulumi.decodeOptionalInput(
        map['trafficDialPercentage'],
        pulumi.decodeNumber,
      ),
    );
  }
}
