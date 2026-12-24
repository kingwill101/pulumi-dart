// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_action.dart';
import 'grpcaction.dart';
import 'httpget_action.dart';
import 'tcpsocket_action.dart';

/// Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
class const Probe({
  /// Not supported by Cloud Run.
  final pulumi.Input<ExecAction?>? exec,

  /// Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
  final pulumi.Input<int?>? failureThreshold,

  /// GRPCAction specifies an action involving a GRPC port.
  final pulumi.Input<GRPCAction?>? grpc,

  /// HTTPGet specifies the http request to perform.
  final pulumi.Input<HTTPGetAction?>? httpGet,

  /// Number of seconds after the container has started before the probe is initiated. Defaults to 0 seconds. Minimum value is 0. Maximum value for liveness probe is 3600. Maximum value for startup probe is 240.
  final pulumi.Input<int?>? initialDelaySeconds,

  /// How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1. Maximum value for liveness probe is 3600. Maximum value for startup probe is 240. Must be greater or equal than timeout_seconds.
  final pulumi.Input<int?>? periodSeconds,

  /// Minimum consecutive successes for the probe to be considered successful after having failed. Must be 1 if set.
  final pulumi.Input<int?>? successThreshold,

  /// TCPSocket specifies an action involving a TCP port.
  final pulumi.Input<TCPSocketAction?>? tcpSocket,

  /// Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. Maximum value is 3600. Must be smaller than period_seconds; if period_seconds is not set, must be less or equal than 10.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          ?pulumi.Input.mapOptionalInputValue<ExecAction, Map<String, dynamic>>(
            exec,
            (value) => value.toMap(),
          ),
      'failureThreshold': ?failureThreshold,
      'grpc':
          ?pulumi.Input.mapOptionalInputValue<GRPCAction, Map<String, dynamic>>(
            grpc,
            (value) => value.toMap(),
          ),
      'httpGet':
          ?pulumi.Input.mapOptionalInputValue<
            HTTPGetAction,
            Map<String, dynamic>
          >(httpGet, (value) => value.toMap()),
      'initialDelaySeconds': ?initialDelaySeconds,
      'periodSeconds': ?periodSeconds,
      'successThreshold': ?successThreshold,
      'tcpSocket':
          ?pulumi.Input.mapOptionalInputValue<
            TCPSocketAction,
            Map<String, dynamic>
          >(tcpSocket, (value) => value.toMap()),
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeOptionalObjectInput(map['exec'], ExecAction.fromMap),
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      grpc: pulumi.decodeOptionalObjectInput(map['grpc'], GRPCAction.fromMap),
      httpGet: pulumi.decodeOptionalObjectInput(
        map['httpGet'],
        HTTPGetAction.fromMap,
      ),
      initialDelaySeconds: pulumi.decodeOptionalInput(
        map['initialDelaySeconds'],
        pulumi.decodeInt,
      ),
      periodSeconds: pulumi.decodeOptionalInput(
        map['periodSeconds'],
        pulumi.decodeInt,
      ),
      successThreshold: pulumi.decodeOptionalInput(
        map['successThreshold'],
        pulumi.decodeInt,
      ),
      tcpSocket: pulumi.decodeOptionalObjectInput(
        map['tcpSocket'],
        TCPSocketAction.fromMap,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
