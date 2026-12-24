// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hpaconfig_response.dart';
import 'resource_limits_response.dart';
import 'resource_requests_response.dart';

/// This cofiguration provides infra configs like rate limit threshold which need to be configurable for every connector version
class const ConnectorVersionInfraConfigResponse({
  /// The window used for ratelimiting runtime requests to connections.
  required final pulumi.Input<String> connectionRatelimitWindowSeconds,

  /// HPA autoscaling config.
  required final pulumi.Input<HPAConfigResponse> hpaConfig,

  /// Max QPS supported for internal requests originating from Connd.
  required final pulumi.Input<String> internalclientRatelimitThreshold,

  /// Max QPS supported by the connector version before throttling of requests.
  required final pulumi.Input<String> ratelimitThreshold,

  /// System resource limits.
  required final pulumi.Input<ResourceLimitsResponse> resourceLimits,

  /// System resource requests.
  required final pulumi.Input<ResourceRequestsResponse> resourceRequests,

  /// The name of shared connector deployment.
  required final pulumi.Input<String> sharedDeployment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionRatelimitWindowSeconds': connectionRatelimitWindowSeconds,
      'hpaConfig':
          pulumi.Input.mapInputValue<HPAConfigResponse, Map<String, dynamic>>(
            hpaConfig,
            (value) => value.toMap(),
          ),
      'internalclientRatelimitThreshold': internalclientRatelimitThreshold,
      'ratelimitThreshold': ratelimitThreshold,
      'resourceLimits':
          pulumi.Input.mapInputValue<
            ResourceLimitsResponse,
            Map<String, dynamic>
          >(resourceLimits, (value) => value.toMap()),
      'resourceRequests':
          pulumi.Input.mapInputValue<
            ResourceRequestsResponse,
            Map<String, dynamic>
          >(resourceRequests, (value) => value.toMap()),
      'sharedDeployment': sharedDeployment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionRatelimitWindowSeconds: pulumi.decodeInput(
        map['connectionRatelimitWindowSeconds'],
        pulumi.decodeString,
      ),
      hpaConfig: pulumi.decodeObjectInput(
        map['hpaConfig'],
        HPAConfigResponse.fromMap,
      ),
      internalclientRatelimitThreshold: pulumi.decodeInput(
        map['internalclientRatelimitThreshold'],
        pulumi.decodeString,
      ),
      ratelimitThreshold: pulumi.decodeInput(
        map['ratelimitThreshold'],
        pulumi.decodeString,
      ),
      resourceLimits: pulumi.decodeObjectInput(
        map['resourceLimits'],
        ResourceLimitsResponse.fromMap,
      ),
      resourceRequests: pulumi.decodeObjectInput(
        map['resourceRequests'],
        ResourceRequestsResponse.fromMap,
      ),
      sharedDeployment: pulumi.decodeInput(
        map['sharedDeployment'],
        pulumi.decodeString,
      ),
    );
  }
}
