// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_connection_monitor_test_configuration_http_configuration_request_header.dart';

class const NetworkConnectionMonitorTestConfigurationHttpConfiguration({
  /// The HTTP method for the HTTP request. Possible values are `Get` and `Post`. Defaults to `Get`.
  final pulumi.Input<String?>? method,

  /// The path component of the URI. It only accepts the absolute path.
  final pulumi.Input<String?>? path,

  /// The port for the HTTP connection.
  final pulumi.Input<int?>? port,

  /// Should HTTPS be preferred over HTTP in cases where the choice is not explicit? Defaults to `false`.
  final pulumi.Input<bool?>? preferHttps,

  /// A `requestHeader` block as defined below.
  final pulumi.Input<
    List<
      NetworkConnectionMonitorTestConfigurationHttpConfigurationRequestHeader
    >?
  >?
  requestHeaders,

  /// The HTTP status codes to consider successful. For instance, `2xx`, `301-304` and `418`.
  final pulumi.Input<List<String>?>? validStatusCodeRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': ?method,
      'path': ?path,
      'port': ?port,
      'preferHttps': ?preferHttps,
      'requestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              NetworkConnectionMonitorTestConfigurationHttpConfigurationRequestHeader
            >,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkConnectionMonitorTestConfigurationHttpConfigurationRequestHeader,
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
      preferHttps: pulumi.decodeOptionalInput(
        map['preferHttps'],
        pulumi.decodeBool,
      ),
      requestHeaders: pulumi.decodeOptionalInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkConnectionMonitorTestConfigurationHttpConfigurationRequestHeader
              .fromMap,
        ),
      ),
      validStatusCodeRanges: pulumi.decodeOptionalInput(
        map['validStatusCodeRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
