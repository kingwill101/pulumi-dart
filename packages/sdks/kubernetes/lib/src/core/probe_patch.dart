// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_action_patch.dart';
import 'grpcaction_patch.dart';
import 'httpget_action_patch.dart';
import 'tcpsocket_action_patch.dart';

/// Probe describes a health check to be performed against a container to determine whether it is alive or ready to receive traffic.
class const ProbePatch({
  /// Exec specifies a command to execute in the container.
  final pulumi.Input<ExecActionPatch?>? exec,

  /// Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
  final pulumi.Input<int?>? failureThreshold,

  /// GRPC specifies a GRPC HealthCheckRequest.
  final pulumi.Input<GRPCActionPatch?>? grpc,

  /// HTTPGet specifies an HTTP GET request to perform.
  final pulumi.Input<HTTPGetActionPatch?>? httpGet,

  /// Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
  final pulumi.Input<int?>? initialDelaySeconds,

  /// How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
  final pulumi.Input<int?>? periodSeconds,

  /// Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
  final pulumi.Input<int?>? successThreshold,

  /// TCPSocket specifies a connection to a TCP port.
  final pulumi.Input<TCPSocketActionPatch?>? tcpSocket,

  /// Optional duration in seconds the pod needs to terminate gracefully upon probe failure. The grace period is the duration in seconds after the processes running in the pod are sent a termination signal and the time when the processes are forcibly halted with a kill signal. Set this value longer than the expected cleanup time for your process. If this value is nil, the pod's terminationGracePeriodSeconds will be used. Otherwise, this value overrides the value provided by the pod spec. Value must be non-negative integer. The value zero indicates stop immediately via the kill signal (no opportunity to shut down). This is a beta field and requires enabling ProbeTerminationGracePeriod feature gate. Minimum value is 1. spec.terminationGracePeriodSeconds is used if unset.
  final pulumi.Input<int?>? terminationGracePeriodSeconds,

  /// Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          ?pulumi.Input.mapOptionalInputValue<
            ExecActionPatch,
            Map<String, dynamic>
          >(exec, (value) => value.toMap()),
      'failureThreshold': ?failureThreshold,
      'grpc':
          ?pulumi.Input.mapOptionalInputValue<
            GRPCActionPatch,
            Map<String, dynamic>
          >(grpc, (value) => value.toMap()),
      'httpGet':
          ?pulumi.Input.mapOptionalInputValue<
            HTTPGetActionPatch,
            Map<String, dynamic>
          >(httpGet, (value) => value.toMap()),
      'initialDelaySeconds': ?initialDelaySeconds,
      'periodSeconds': ?periodSeconds,
      'successThreshold': ?successThreshold,
      'tcpSocket':
          ?pulumi.Input.mapOptionalInputValue<
            TCPSocketActionPatch,
            Map<String, dynamic>
          >(tcpSocket, (value) => value.toMap()),
      'terminationGracePeriodSeconds': ?terminationGracePeriodSeconds,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeOptionalObjectInput(
        map['exec'],
        ExecActionPatch.fromMap,
      ),
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      grpc: pulumi.decodeOptionalObjectInput(
        map['grpc'],
        GRPCActionPatch.fromMap,
      ),
      httpGet: pulumi.decodeOptionalObjectInput(
        map['httpGet'],
        HTTPGetActionPatch.fromMap,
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
        TCPSocketActionPatch.fromMap,
      ),
      terminationGracePeriodSeconds: pulumi.decodeOptionalInput(
        map['terminationGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
