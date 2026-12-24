// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_pool_template_container_liveness_probe_http_get_http_header.dart';

class const WorkerPoolTemplateContainerLivenessProbeHttpGet({
  /// Optional. Custom headers to set in the request. HTTP allows repeated headers.
  /// Structure is documented below.
  final pulumi.Input<
    List<WorkerPoolTemplateContainerLivenessProbeHttpGetHttpHeader>?
  >?
  httpHeaders,

  /// Optional. Path to access on the HTTP server. Defaults to '/'.
  final pulumi.Input<String?>? path,

  /// Optional. Port number to access on the container. Must be in the range 1 to 65535. If not specified, defaults to the exposed port of the container, which is the value of container.ports[0].containerPort.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerPoolTemplateContainerLivenessProbeHttpGetHttpHeader>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerPoolTemplateContainerLivenessProbeHttpGetHttpHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': ?path,
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerPoolTemplateContainerLivenessProbeHttpGetHttpHeader.fromMap,
        ),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
