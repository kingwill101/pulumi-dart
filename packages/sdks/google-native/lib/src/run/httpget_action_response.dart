// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'httpheader_response.dart';

/// HTTPGetAction describes an action based on HTTP Get requests.
class const HTTPGetActionResponse({
  /// Not supported by Cloud Run.
  required final pulumi.Input<String> host,

  /// Custom headers to set in the request. HTTP allows repeated headers.
  required final pulumi.Input<List<HTTPHeaderResponse>> httpHeaders,

  /// Path to access on the HTTP server.
  required final pulumi.Input<String> path,

  /// Port number to access on the container. Number must be in the range 1 to 65535.
  required final pulumi.Input<int> port,

  /// Not supported by Cloud Run.
  required final pulumi.Input<String> scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'httpHeaders':
          pulumi.Input.mapInputValue<
            List<HTTPHeaderResponse>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  HTTPHeaderResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': path,
      'port': port,
      'scheme': scheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      httpHeaders: pulumi.decodeInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(value, HTTPHeaderResponse.fromMap),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString),
    );
  }
}
