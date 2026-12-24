// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_header.dart';

/// The container Http Get settings, for liveness or readiness probe
class const ContainerHttpGet({
  /// The HTTP headers.
  final pulumi.Input<List<HttpHeader>?>? httpHeaders,

  /// The path to probe.
  final pulumi.Input<String?>? path,

  /// The port number to probe.
  required final pulumi.Input<int> port,

  /// The scheme.
  final pulumi.Input<dynamic>? scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpHeader>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<HttpHeader, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'path': ?path,
      'port': port,
      'scheme': ?scheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(value, HttpHeader.fromMap),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      scheme: pulumi.decodeOptionalInput(map['scheme'], (value) => value),
    );
  }
}
