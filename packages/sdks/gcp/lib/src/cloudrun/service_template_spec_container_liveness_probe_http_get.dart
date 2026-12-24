// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_spec_container_liveness_probe_http_get_http_header.dart';

class const ServiceTemplateSpecContainerLivenessProbeHttpGet({
  /// Custom headers to set in the request. HTTP allows repeated headers.
  /// Structure is documented below.
  final pulumi.Input<
    List<ServiceTemplateSpecContainerLivenessProbeHttpGetHttpHeader>?
  >?
  httpHeaders,

  /// Path to access on the HTTP server. If set, it should not be empty string.
  final pulumi.Input<String?>? path,

  /// Port number to access on the container. Number must be in the range 1 to 65535.
  /// If not specified, defaults to the same value as container.ports[0].containerPort.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTemplateSpecContainerLivenessProbeHttpGetHttpHeader>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTemplateSpecContainerLivenessProbeHttpGetHttpHeader,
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
          ServiceTemplateSpecContainerLivenessProbeHttpGetHttpHeader.fromMap,
        ),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
