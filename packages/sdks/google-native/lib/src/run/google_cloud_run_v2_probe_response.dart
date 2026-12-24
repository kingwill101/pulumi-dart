// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_grpcaction_response.dart';
import 'google_cloud_run_v2_httpget_action_response.dart';
import 'google_cloud_run_v2_tcpsocket_action_response.dart';

/// Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
class const GoogleCloudRunV2ProbeResponse({
  /// Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
  required final pulumi.Input<int> failureThreshold,

  /// GRPC specifies an action involving a gRPC port. Exactly one of httpGet, tcpSocket, or grpc must be specified.
  required final pulumi.Input<GoogleCloudRunV2GRPCActionResponse> grpc,

  /// HTTPGet specifies the http request to perform. Exactly one of httpGet, tcpSocket, or grpc must be specified.
  required final pulumi.Input<GoogleCloudRunV2HTTPGetActionResponse> httpGet,

  /// Number of seconds after the container has started before the probe is initiated. Defaults to 0 seconds. Minimum value is 0. Maximum value for liveness probe is 3600. Maximum value for startup probe is 240.
  required final pulumi.Input<int> initialDelaySeconds,

  /// How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1. Maximum value for liveness probe is 3600. Maximum value for startup probe is 240. Must be greater or equal than timeout_seconds.
  required final pulumi.Input<int> periodSeconds,

  /// TCPSocket specifies an action involving a TCP port. Exactly one of httpGet, tcpSocket, or grpc must be specified.
  required final pulumi.Input<GoogleCloudRunV2TCPSocketActionResponse>
  tcpSocket,

  /// Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. Maximum value is 3600. Must be smaller than period_seconds.
  required final pulumi.Input<int> timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureThreshold': failureThreshold,
      'grpc':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2GRPCActionResponse,
            Map<String, dynamic>
          >(grpc, (value) => value.toMap()),
      'httpGet':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2HTTPGetActionResponse,
            Map<String, dynamic>
          >(httpGet, (value) => value.toMap()),
      'initialDelaySeconds': initialDelaySeconds,
      'periodSeconds': periodSeconds,
      'tcpSocket':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2TCPSocketActionResponse,
            Map<String, dynamic>
          >(tcpSocket, (value) => value.toMap()),
      'timeoutSeconds': timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureThreshold: pulumi.decodeInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      grpc: pulumi.decodeObjectInput(
        map['grpc'],
        GoogleCloudRunV2GRPCActionResponse.fromMap,
      ),
      httpGet: pulumi.decodeObjectInput(
        map['httpGet'],
        GoogleCloudRunV2HTTPGetActionResponse.fromMap,
      ),
      initialDelaySeconds: pulumi.decodeInput(
        map['initialDelaySeconds'],
        pulumi.decodeInt,
      ),
      periodSeconds: pulumi.decodeInput(map['periodSeconds'], pulumi.decodeInt),
      tcpSocket: pulumi.decodeObjectInput(
        map['tcpSocket'],
        GoogleCloudRunV2TCPSocketActionResponse.fromMap,
      ),
      timeoutSeconds: pulumi.decodeInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
