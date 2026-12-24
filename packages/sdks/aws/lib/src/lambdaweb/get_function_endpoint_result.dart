// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_endpoint_revision_weight.dart';
import 'get_function_endpoint_scaling_config.dart';
import 'get_function_endpoint_throttle_config.dart';

/// Result data returned by getFunctionEndpoint.
class const GetFunctionEndpointResult({
  /// ARN of the endpoint.
  final String? arn,

  /// Authentication mode of the endpoint.
  final String? authType,

  /// Deployment mode of the endpoint.
  final String? autoDeploymentMode,

  /// Description of the endpoint.
  final String? description,

  /// HTTPS domain of the endpoint. Empty for `PerRegion` endpoints, which only expose `regionalDomainNames`.
  final String? domainName,
  final String? endpointName,

  /// Endpoint type (`HomeRegion`, `MultiRegion` or `PerRegion`).
  final String? endpointType,
  final String? functionName,
  final String? region,

  /// Map of Region to that Region's independent domain name.
  final Map<String, String>? regionalDomainNames,

  /// Regions the endpoint spans.
  final List<String>? regions,

  /// Revisions the endpoint routes to, each with `revisionId` and `weight`. Under `autoDeploymentMode = "Disabled"` these are the weights a canary or blue/green shift set; under `LatestRevision` the service reports its own ephemeral routing.
  final List<GetFunctionEndpointRevisionWeight>? revisionWeights,

  /// Scaling limits of the endpoint. See below.
  final List<GetFunctionEndpointScalingConfig>? scalingConfigs,

  /// Current state of the endpoint.
  final String? state,

  /// Reason for the current state, which names the failing Region when a `MultiRegion` or `PerRegion` endpoint could not deploy everywhere.
  final String? stateReason,

  /// Request throttling of the endpoint. See below.
  final List<GetFunctionEndpointThrottleConfig>? throttleConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authType': ?authType,
      'autoDeploymentMode': ?autoDeploymentMode,
      'description': ?description,
      'domainName': ?domainName,
      'endpointName': ?endpointName,
      'endpointType': ?endpointType,
      'functionName': ?functionName,
      'region': ?region,
      'regionalDomainNames': ?regionalDomainNames,
      'regions': ?regions,
      'revisionWeights': ?switch (revisionWeights) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionEndpointRevisionWeight,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scalingConfigs': ?switch (scalingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionEndpointScalingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'stateReason': ?stateReason,
      'throttleConfigs': ?switch (throttleConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionEndpointThrottleConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authType: pulumi.decodeOptional(map['authType'], pulumi.decodeString),
      autoDeploymentMode: pulumi.decodeOptional(
        map['autoDeploymentMode'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      endpointName: pulumi.decodeOptional(
        map['endpointName'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeOptional(
        map['endpointType'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptional(
        map['functionName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      regionalDomainNames: pulumi.decodeOptional(
        map['regionalDomainNames'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      revisionWeights: pulumi.decodeOptional(
        map['revisionWeights'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionEndpointRevisionWeight.fromMap,
        ),
      ),
      scalingConfigs: pulumi.decodeOptional(
        map['scalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionEndpointScalingConfig.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptional(
        map['stateReason'],
        pulumi.decodeString,
      ),
      throttleConfigs: pulumi.decodeOptional(
        map['throttleConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionEndpointThrottleConfig.fromMap,
        ),
      ),
    );
  }
}
