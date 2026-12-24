// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backend_service_log_config_request_header.dart';
import 'get_backend_service_log_config_response_header.dart';

class const GetBackendServiceLogConfig({
  /// Whether to enable logging for the load balancer traffic served by this backend service.
  required final pulumi.Input<bool> enable,

  /// This field can only be specified if logging is enabled for this backend service and "logConfig.optionalMode"
  /// was set to CUSTOM. Contains a list of optional fields you want to include in the logs.
  /// For example: serverInstance, serverGkeDetails.cluster, serverGkeDetails.pod.podNamespace
  /// For example: orca_load_report, tls.protocol
  required final pulumi.Input<List<String>> optionalFields,

  /// Specifies the optional logging mode for the load balancer traffic.
  /// Supported values: INCLUDE_ALL_OPTIONAL, EXCLUDE_ALL_OPTIONAL, CUSTOM. Possible values: ["INCLUDE_ALL_OPTIONAL", "EXCLUDE_ALL_OPTIONAL", "CUSTOM"]
  required final pulumi.Input<String> optionalMode,

  /// This field can only be specified if logging is enabled for this backend service and if the BackendService protocol is one of HTTP, HTTPS, HTTP2 and GRPC. Contains a list of request headers to be logged.
  required final pulumi.Input<List<GetBackendServiceLogConfigRequestHeader>>
  requestHeaders,

  /// This field can only be specified if logging is enabled for this backend service and if the BackendService protocol is one of HTTP, HTTPS, HTTP2 and GRPC. Contains a list of response headers to be logged.
  required final pulumi.Input<List<GetBackendServiceLogConfigResponseHeader>>
  responseHeaders,

  /// This field can only be specified if logging is enabled for this backend service. The value of
  /// the field must be in [0, 1]. This configures the sampling rate of requests to the load balancer
  /// where 1.0 means all logged requests are reported and 0.0 means no logged requests are reported.
  /// The default value is 1.0.
  required final pulumi.Input<double> sampleRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enable': enable,
      'optionalFields': optionalFields,
      'optionalMode': optionalMode,
      'requestHeaders':
          pulumi.Input.mapInputValue<
            List<GetBackendServiceLogConfigRequestHeader>,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackendServiceLogConfigRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseHeaders':
          pulumi.Input.mapInputValue<
            List<GetBackendServiceLogConfigResponseHeader>,
            List<Map<String, dynamic>>
          >(
            responseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackendServiceLogConfigResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sampleRate': sampleRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool),
      optionalFields: pulumi.decodeInput(
        map['optionalFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      optionalMode: pulumi.decodeInput(
        map['optionalMode'],
        pulumi.decodeString,
      ),
      requestHeaders: pulumi.decodeInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceLogConfigRequestHeader.fromMap,
        ),
      ),
      responseHeaders: pulumi.decodeInput(
        map['responseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceLogConfigResponseHeader.fromMap,
        ),
      ),
      sampleRate: pulumi.decodeInput(map['sampleRate'], pulumi.decodeNumber),
    );
  }
}
