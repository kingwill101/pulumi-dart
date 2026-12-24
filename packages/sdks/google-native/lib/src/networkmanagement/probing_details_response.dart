// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_location_response.dart';
import 'endpoint_info_response.dart';
import 'latency_distribution_response.dart';
import 'status_response.dart';

/// Results of active probing from the last run of the test.
class const ProbingDetailsResponse({
  /// The reason probing was aborted.
  required final pulumi.Input<String> abortCause,

  /// The EdgeLocation from which a packet destined for/originating from the internet will egress/ingress the Google network. This will only be populated for a connectivity test which has an internet destination/source address. The absence of this field *must not* be used as an indication that the destination/source is part of the Google network.
  required final pulumi.Input<EdgeLocationResponse> destinationEgressLocation,

  /// The source and destination endpoints derived from the test input and used for active probing.
  required final pulumi.Input<EndpointInfoResponse> endpointInfo,

  /// Details about an internal failure or the cancellation of active probing.
  required final pulumi.Input<StatusResponse> error,

  /// Latency as measured by active probing in one direction: from the source to the destination endpoint.
  required final pulumi.Input<LatencyDistributionResponse> probingLatency,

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
            EdgeLocationResponse,
            Map<String, dynamic>
          >(destinationEgressLocation, (value) => value.toMap()),
      'endpointInfo':
          pulumi.Input.mapInputValue<
            EndpointInfoResponse,
            Map<String, dynamic>
          >(endpointInfo, (value) => value.toMap()),
      'error': pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
        error,
        (value) => value.toMap(),
      ),
      'probingLatency':
          pulumi.Input.mapInputValue<
            LatencyDistributionResponse,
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
        EdgeLocationResponse.fromMap,
      ),
      endpointInfo: pulumi.decodeObjectInput(
        map['endpointInfo'],
        EndpointInfoResponse.fromMap,
      ),
      error: pulumi.decodeObjectInput(map['error'], StatusResponse.fromMap),
      probingLatency: pulumi.decodeObjectInput(
        map['probingLatency'],
        LatencyDistributionResponse.fromMap,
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
