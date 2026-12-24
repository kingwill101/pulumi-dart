// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_action_response.dart';
import 'grpcaction_response.dart';
import 'httpget_action_response.dart';
import 'tcpsocket_action_response.dart';

/// Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
class const ProbeResponse({
  /// Not supported by Cloud Run.
  required final pulumi.Input<ExecActionResponse> exec,

  /// Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
  required final pulumi.Input<int> failureThreshold,

  /// GRPCAction specifies an action involving a GRPC port.
  required final pulumi.Input<GRPCActionResponse> grpc,

  /// HTTPGet specifies the http request to perform.
  required final pulumi.Input<HTTPGetActionResponse> httpGet,

  /// Number of seconds after the container has started before the probe is initiated. Defaults to 0 seconds. Minimum value is 0. Maximum value for liveness probe is 3600. Maximum value for startup probe is 240.
  required final pulumi.Input<int> initialDelaySeconds,

  /// How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1. Maximum value for liveness probe is 3600. Maximum value for startup probe is 240. Must be greater or equal than timeout_seconds.
  required final pulumi.Input<int> periodSeconds,

  /// Minimum consecutive successes for the probe to be considered successful after having failed. Must be 1 if set.
  required final pulumi.Input<int> successThreshold,

  /// TCPSocket specifies an action involving a TCP port.
  required final pulumi.Input<TCPSocketActionResponse> tcpSocket,

  /// Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. Maximum value is 3600. Must be smaller than period_seconds; if period_seconds is not set, must be less or equal than 10.
  required final pulumi.Input<int> timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          pulumi.Input.mapInputValue<ExecActionResponse, Map<String, dynamic>>(
            exec,
            (value) => value.toMap(),
          ),
      'failureThreshold': failureThreshold,
      'grpc':
          pulumi.Input.mapInputValue<GRPCActionResponse, Map<String, dynamic>>(
            grpc,
            (value) => value.toMap(),
          ),
      'httpGet':
          pulumi.Input.mapInputValue<
            HTTPGetActionResponse,
            Map<String, dynamic>
          >(httpGet, (value) => value.toMap()),
      'initialDelaySeconds': initialDelaySeconds,
      'periodSeconds': periodSeconds,
      'successThreshold': successThreshold,
      'tcpSocket':
          pulumi.Input.mapInputValue<
            TCPSocketActionResponse,
            Map<String, dynamic>
          >(tcpSocket, (value) => value.toMap()),
      'timeoutSeconds': timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeObjectInput(map['exec'], ExecActionResponse.fromMap),
      failureThreshold: pulumi.decodeInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      grpc: pulumi.decodeObjectInput(map['grpc'], GRPCActionResponse.fromMap),
      httpGet: pulumi.decodeObjectInput(
        map['httpGet'],
        HTTPGetActionResponse.fromMap,
      ),
      initialDelaySeconds: pulumi.decodeInput(
        map['initialDelaySeconds'],
        pulumi.decodeInt,
      ),
      periodSeconds: pulumi.decodeInput(map['periodSeconds'], pulumi.decodeInt),
      successThreshold: pulumi.decodeInput(
        map['successThreshold'],
        pulumi.decodeInt,
      ),
      tcpSocket: pulumi.decodeObjectInput(
        map['tcpSocket'],
        TCPSocketActionResponse.fromMap,
      ),
      timeoutSeconds: pulumi.decodeInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
