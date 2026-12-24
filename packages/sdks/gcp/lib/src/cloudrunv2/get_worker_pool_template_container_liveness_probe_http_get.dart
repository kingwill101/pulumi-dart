// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_pool_template_container_liveness_probe_http_get_http_header.dart';

class const GetWorkerPoolTemplateContainerLivenessProbeHttpGet({
  /// Optional. Custom headers to set in the request. HTTP allows repeated headers.
  required final pulumi.Input<
    List<GetWorkerPoolTemplateContainerLivenessProbeHttpGetHttpHeader>
  >
  httpHeaders,

  /// Optional. Path to access on the HTTP server. Defaults to '/'.
  required final pulumi.Input<String> path,

  /// Optional. Port number to access on the container. Must be in the range 1 to 65535. If not specified, defaults to the exposed port of the container, which is the value of container.ports[0].containerPort.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpHeaders':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerLivenessProbeHttpGetHttpHeader>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerLivenessProbeHttpGetHttpHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': path,
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpHeaders: pulumi.decodeInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateContainerLivenessProbeHttpGetHttpHeader.fromMap,
        ),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
