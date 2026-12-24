import 'package:pulumi/pulumi.dart' as pulumi;

import 'httpheader_patch.dart';

/// HTTPGetAction describes an action based on HTTP Get requests.
class const HTTPGetActionPatch({
  /// Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
  final pulumi.Input<String?>? host,

  /// Custom headers to set in the request. HTTP allows repeated headers.
  final pulumi.Input<List<HTTPHeaderPatch>?>? httpHeaders,

  /// Path to access on the HTTP server.
  final pulumi.Input<String?>? path,

  /// Name or number of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
  final pulumi.Input<dynamic>? port,

  /// Protocol selects the wire protocol for the probe connection. Nil defaults to HTTP/1.1.
  final pulumi.Input<String?>? protocol,

  /// Scheme to use for connecting to the host. Defaults to HTTP.
  final pulumi.Input<String?>? scheme,
}) {
  /// Typed view of [port].
  pulumi.Output<pulumi.StringOrInt?>? get portValue =>
      port?.toOutput().apply<pulumi.StringOrInt?>(
        (value) => value == null ? null : pulumi.StringOrInt.fromValue(value),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'httpHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<HTTPHeaderPatch>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<HTTPHeaderPatch, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'path': ?path,
      'port': ?port,
      'protocol': ?protocol,
      'scheme': ?scheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(value, HTTPHeaderPatch.fromMap),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], (value) => value),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
    );
  }
}
