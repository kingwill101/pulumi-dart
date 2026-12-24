// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'httpheader.dart';

/// HTTPGetAction describes an action based on HTTP Get requests.
class const HTTPGetAction({
  /// Not supported by Cloud Run.
  final pulumi.Input<String?>? host,

  /// Custom headers to set in the request. HTTP allows repeated headers.
  final pulumi.Input<List<HTTPHeader>?>? httpHeaders,

  /// Path to access on the HTTP server.
  final pulumi.Input<String?>? path,

  /// Port number to access on the container. Number must be in the range 1 to 65535.
  final pulumi.Input<int?>? port,

  /// Not supported by Cloud Run.
  final pulumi.Input<String?>? scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'httpHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<HTTPHeader>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<HTTPHeader, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'path': ?path,
      'port': ?port,
      'scheme': ?scheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(value, HTTPHeader.fromMap),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
    );
  }
}
