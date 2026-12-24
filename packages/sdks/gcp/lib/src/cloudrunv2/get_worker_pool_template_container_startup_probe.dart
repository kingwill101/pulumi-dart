// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_pool_template_container_startup_probe_grpc.dart';
import 'get_worker_pool_template_container_startup_probe_http_get.dart';
import 'get_worker_pool_template_container_startup_probe_tcp_socket.dart';

class const GetWorkerPoolTemplateContainerStartupProbe({
  /// Optional. Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
  required final pulumi.Input<int> failureThreshold,

  /// Optional. GRPC specifies an action involving a gRPC port. Exactly one of httpGet, tcpSocket, or grpc must be specified.
  required final pulumi.Input<
    List<GetWorkerPoolTemplateContainerStartupProbeGrpc>
  >
  grpcs,

  /// Optional. HTTPGet specifies the http request to perform. Exactly one of httpGet, tcpSocket, or grpc must be specified.
  required final pulumi.Input<
    List<GetWorkerPoolTemplateContainerStartupProbeHttpGet>
  >
  httpGets,

  /// Optional. Number of seconds after the container has started before the probe is initiated. Defaults to 0 seconds. Minimum value is 0. Maximum value for liveness probe is 3600. Maximum value for startup probe is 240.
  required final pulumi.Input<int> initialDelaySeconds,

  /// Optional. How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1. Maximum value for liveness probe is 3600. Maximum value for startup probe is 240. Must be greater or equal than timeout_seconds.
  required final pulumi.Input<int> periodSeconds,

  /// Optional. TCPSocket specifies an action involving a TCP port. Exactly one of httpGet, tcpSocket, or grpc must be specified.
  required final pulumi.Input<
    List<GetWorkerPoolTemplateContainerStartupProbeTcpSocket>
  >
  tcpSockets,

  /// Optional. Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. Maximum value is 3600. Must be smaller than period_seconds.
  required final pulumi.Input<int> timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureThreshold': failureThreshold,
      'grpcs':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerStartupProbeGrpc>,
            List<Map<String, dynamic>>
          >(
            grpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerStartupProbeGrpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpGets':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerStartupProbeHttpGet>,
            List<Map<String, dynamic>>
          >(
            httpGets,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerStartupProbeHttpGet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initialDelaySeconds': initialDelaySeconds,
      'periodSeconds': periodSeconds,
      'tcpSockets':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerStartupProbeTcpSocket>,
            List<Map<String, dynamic>>
          >(
            tcpSockets,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerStartupProbeTcpSocket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeoutSeconds': timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureThreshold: pulumi.decodeInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      grpcs: pulumi.decodeInput(
        map['grpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateContainerStartupProbeGrpc.fromMap,
        ),
      ),
      httpGets: pulumi.decodeInput(
        map['httpGets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateContainerStartupProbeHttpGet.fromMap,
        ),
      ),
      initialDelaySeconds: pulumi.decodeInput(
        map['initialDelaySeconds'],
        pulumi.decodeInt,
      ),
      periodSeconds: pulumi.decodeInput(map['periodSeconds'], pulumi.decodeInt),
      tcpSockets: pulumi.decodeInput(
        map['tcpSockets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateContainerStartupProbeTcpSocket.fromMap,
        ),
      ),
      timeoutSeconds: pulumi.decodeInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
