// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_header_option_response_compute_beta.dart';

/// The request and response header transformations that take effect before the request is passed along to the selected backendService.
class const HttpHeaderActionResponseComputeBeta({
  /// Headers to add to a matching request before forwarding the request to the backendService.
  required final pulumi.Input<List<HttpHeaderOptionResponseComputeBeta>>
  requestHeadersToAdd,

  /// A list of header names for headers that need to be removed from the request before forwarding the request to the backendService.
  required final pulumi.Input<List<String>> requestHeadersToRemove,

  /// Headers to add the response before sending the response back to the client.
  required final pulumi.Input<List<HttpHeaderOptionResponseComputeBeta>>
  responseHeadersToAdd,

  /// A list of header names for headers that need to be removed from the response before sending the response back to the client.
  required final pulumi.Input<List<String>> responseHeadersToRemove,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeadersToAdd':
          pulumi.Input.mapInputValue<
            List<HttpHeaderOptionResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            requestHeadersToAdd,
            (value) =>
                pulumi.Input.encodeList<
                  HttpHeaderOptionResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeadersToRemove': requestHeadersToRemove,
      'responseHeadersToAdd':
          pulumi.Input.mapInputValue<
            List<HttpHeaderOptionResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            responseHeadersToAdd,
            (value) =>
                pulumi.Input.encodeList<
                  HttpHeaderOptionResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseHeadersToRemove': responseHeadersToRemove,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeadersToAdd: pulumi.decodeInput(
        map['requestHeadersToAdd'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpHeaderOptionResponseComputeBeta.fromMap,
        ),
      ),
      requestHeadersToRemove: pulumi.decodeInput(
        map['requestHeadersToRemove'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseHeadersToAdd: pulumi.decodeInput(
        map['responseHeadersToAdd'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpHeaderOptionResponseComputeBeta.fromMap,
        ),
      ),
      responseHeadersToRemove: pulumi.decodeInput(
        map['responseHeadersToRemove'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
