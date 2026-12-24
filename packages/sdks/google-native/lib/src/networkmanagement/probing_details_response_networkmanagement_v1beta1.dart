// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_location_response_networkmanagement_v1beta1.dart';
import 'endpoint_info_response_networkmanagement_v1beta1.dart';
import 'latency_distribution_response_networkmanagement_v1beta1.dart';
import 'status_response_networkmanagement_v1beta1.dart';

/// Results of active probing from the last run of the test.
class const ProbingDetailsResponseNetworkmanagementV1beta1({
  /// The reason probing was aborted.
  required final pulumi.Input<String> abortCause,

  /// The EdgeLocation from which a packet destined for/originating from the internet will egress/ingress the Google network. This will only be populated for a connectivity test which has an internet destination/source address. The absence of this field *must not* be used as an indication that the destination/source is part of the Google network.
  required final pulumi.Input<EdgeLocationResponseNetworkmanagementV1beta1>
  destinationEgressLocation,

  /// The source and destination endpoints derived from the test input and used for active probing.
  required final pulumi.Input<EndpointInfoResponseNetworkmanagementV1beta1>
  endpointInfo,

  /// Details about an internal failure or the cancellation of active probing.
  required final pulumi.Input<StatusResponseNetworkmanagementV1beta1> error,

  /// Latency as measured by active probing in one direction: from the source to the destination endpoint.
  required final pulumi.Input<
    LatencyDistributionResponseNetworkmanagementV1beta1
  >
  probingLatency,

  /// The overall result of active probing.
  required final pulumi.Input<String> result,

  /// Number of probes sent.
  required final pulumi.Input<int> sentProbeCount,

  /// Number of probes that reached the destination.
  required final pulumi.Input<int> successfulProbeCount,

  /// The time that reachability was assessed through active probing.
  required final pulumi.Input<String> verifyTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abortCause': abortCause,
      'destinationEgressLocation':
          pulumi.Input.mapInputValue<
            EdgeLocationResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(destinationEgressLocation, (value) => value.toMap()),
      'endpointInfo':
          pulumi.Input.mapInputValue<
            EndpointInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(endpointInfo, (value) => value.toMap()),
      'error':
          pulumi.Input.mapInputValue<
            StatusResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'probingLatency':
          pulumi.Input.mapInputValue<
            LatencyDistributionResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(probingLatency, (value) => value.toMap()),
      'result': result,
      'sentProbeCount': sentProbeCount,
      'successfulProbeCount': successfulProbeCount,
      'verifyTime': verifyTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abortCause: pulumi.decodeInput(map['abortCause'], pulumi.decodeString),
      destinationEgressLocation: pulumi.decodeObjectInput(
        map['destinationEgressLocation'],
        EdgeLocationResponseNetworkmanagementV1beta1.fromMap,
      ),
      endpointInfo: pulumi.decodeObjectInput(
        map['endpointInfo'],
        EndpointInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        StatusResponseNetworkmanagementV1beta1.fromMap,
      ),
      probingLatency: pulumi.decodeObjectInput(
        map['probingLatency'],
        LatencyDistributionResponseNetworkmanagementV1beta1.fromMap,
      ),
      result: pulumi.decodeInput(map['result'], pulumi.decodeString),
      sentProbeCount: pulumi.decodeInput(
        map['sentProbeCount'],
        pulumi.decodeInt,
      ),
      successfulProbeCount: pulumi.decodeInput(
        map['successfulProbeCount'],
        pulumi.decodeInt,
      ),
      verifyTime: pulumi.decodeInput(map['verifyTime'], pulumi.decodeString),
    );
  }
}
