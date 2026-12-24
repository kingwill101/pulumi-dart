// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_container_startup_probe_grpc.dart';
import 'get_service_template_container_startup_probe_http_get.dart';
import 'get_service_template_container_startup_probe_tcp_socket.dart';

class const GetServiceTemplateContainerStartupProbe({
  /// Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
  required final pulumi.Input<int> failureThreshold,

  /// GRPC specifies an action involving a GRPC port.
  required final pulumi.Input<List<GetServiceTemplateContainerStartupProbeGrpc>>
  grpcs,

  /// HTTPGet specifies the http request to perform. Exactly one of HTTPGet or TCPSocket must be specified.
  required final pulumi.Input<
    List<GetServiceTemplateContainerStartupProbeHttpGet>
  >
  httpGets,

  /// Number of seconds after the container has started before the probe is initiated. Defaults to 0 seconds. Minimum value is 0. Maximum value for liveness probe is 3600. Maximum value for startup probe is 240. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
  required final pulumi.Input<int> initialDelaySeconds,

  /// How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1. Maximum value for liveness probe is 3600. Maximum value for startup probe is 240. Must be greater or equal than timeoutSeconds
  required final pulumi.Input<int> periodSeconds,

  /// TCPSocket specifies an action involving a TCP port. Exactly one of HTTPGet or TCPSocket must be specified.
  required final pulumi.Input<
    List<GetServiceTemplateContainerStartupProbeTcpSocket>
  >
  tcpSockets,

  /// Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. Maximum value is 3600. Must be smaller than periodSeconds. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
  required final pulumi.Input<int> timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureThreshold': failureThreshold,
      'grpcs':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerStartupProbeGrpc>,
            List<Map<String, dynamic>>
          >(
            grpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerStartupProbeGrpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpGets':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerStartupProbeHttpGet>,
            List<Map<String, dynamic>>
          >(
            httpGets,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerStartupProbeHttpGet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initialDelaySeconds': initialDelaySeconds,
      'periodSeconds': periodSeconds,
      'tcpSockets':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerStartupProbeTcpSocket>,
            List<Map<String, dynamic>>
          >(
            tcpSockets,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerStartupProbeTcpSocket,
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
          GetServiceTemplateContainerStartupProbeGrpc.fromMap,
        ),
      ),
      httpGets: pulumi.decodeInput(
        map['httpGets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateContainerStartupProbeHttpGet.fromMap,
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
          GetServiceTemplateContainerStartupProbeTcpSocket.fromMap,
        ),
      ),
      timeoutSeconds: pulumi.decodeInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
