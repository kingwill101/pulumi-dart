// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_spec_container_liveness_probe_http_get_http_header.dart';

class const GetServiceTemplateSpecContainerLivenessProbeHttpGet({
  /// Custom headers to set in the request. HTTP allows repeated headers.
  required final pulumi.Input<
    List<GetServiceTemplateSpecContainerLivenessProbeHttpGetHttpHeader>
  >
  httpHeaders,

  /// Path to access on the HTTP server. If set, it should not be empty string.
  required final pulumi.Input<String> path,

  /// Port number to access on the container. Number must be in the range 1 to 65535.
  /// If not specified, defaults to the same value as container.ports[0].containerPort.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpHeaders':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerLivenessProbeHttpGetHttpHeader>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerLivenessProbeHttpGetHttpHeader,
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
          GetServiceTemplateSpecContainerLivenessProbeHttpGetHttpHeader.fromMap,
        ),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
