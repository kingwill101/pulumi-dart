// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_app_probe_response_http_headers.dart';

/// HTTPGet specifies the http request to perform.
class const ContainerAppProbeResponseHttpGet({
  /// Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
  final pulumi.Input<String?>? host,

  /// Custom headers to set in the request. HTTP allows repeated headers.
  final pulumi.Input<List<ContainerAppProbeResponseHttpHeaders>?>? httpHeaders,

  /// Path to access on the HTTP server.
  final pulumi.Input<String?>? path,

  /// Name or number of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
  required final pulumi.Input<int> port,

  /// Scheme to use for connecting to the host. Defaults to HTTP.
  final pulumi.Input<String?>? scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'httpHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerAppProbeResponseHttpHeaders>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerAppProbeResponseHttpHeaders,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': ?path,
      'port': port,
      'scheme': ?scheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerAppProbeResponseHttpHeaders.fromMap,
        ),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
    );
  }
}
