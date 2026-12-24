// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'httpheader_response.dart';

/// Describes the HTTP configuration.
class const ConnectionMonitorHttpConfigurationResponse({
  /// The HTTP method to use.
  final pulumi.Input<String?>? method,

  /// The path component of the URI. For instance, "/dir1/dir2".
  final pulumi.Input<String?>? path,

  /// The port to connect to.
  final pulumi.Input<int?>? port,

  /// Value indicating whether HTTPS is preferred over HTTP in cases where the choice is not explicit.
  final pulumi.Input<bool?>? preferHTTPS,

  /// The HTTP headers to transmit with the request.
  final pulumi.Input<List<HTTPHeaderResponse>?>? requestHeaders,

  /// HTTP status codes to consider successful. For instance, "2xx,301-304,418".
  final pulumi.Input<List<String>?>? validStatusCodeRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': ?method,
      'path': ?path,
      'port': ?port,
      'preferHTTPS': ?preferHTTPS,
      'requestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<HTTPHeaderResponse>,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  HTTPHeaderResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validStatusCodeRanges': ?validStatusCodeRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      preferHTTPS: pulumi.decodeOptionalInput(
        map['preferHTTPS'],
        pulumi.decodeBool,
      ),
      requestHeaders: pulumi.decodeOptionalInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(value, HTTPHeaderResponse.fromMap),
      ),
      validStatusCodeRanges: pulumi.decodeOptionalInput(
        map['validStatusCodeRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
