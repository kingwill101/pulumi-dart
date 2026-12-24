// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_header_option_response_compute_v1.dart';

/// The request and response header transformations that take effect before the request is passed along to the selected backendService.
class const HttpHeaderActionResponseComputeV1({
  /// Headers to add to a matching request before forwarding the request to the backendService.
  required final pulumi.Input<List<HttpHeaderOptionResponseComputeV1>>
  requestHeadersToAdd,

  /// A list of header names for headers that need to be removed from the request before forwarding the request to the backendService.
  required final pulumi.Input<List<String>> requestHeadersToRemove,

  /// Headers to add the response before sending the response back to the client.
  required final pulumi.Input<List<HttpHeaderOptionResponseComputeV1>>
  responseHeadersToAdd,

  /// A list of header names for headers that need to be removed from the response before sending the response back to the client.
  required final pulumi.Input<List<String>> responseHeadersToRemove,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeadersToAdd':
          pulumi.Input.mapInputValue<
            List<HttpHeaderOptionResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            requestHeadersToAdd,
            (value) =>
                pulumi.Input.encodeList<
                  HttpHeaderOptionResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestHeadersToRemove': requestHeadersToRemove,
      'responseHeadersToAdd':
          pulumi.Input.mapInputValue<
            List<HttpHeaderOptionResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            responseHeadersToAdd,
            (value) =>
                pulumi.Input.encodeList<
                  HttpHeaderOptionResponseComputeV1,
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
          HttpHeaderOptionResponseComputeV1.fromMap,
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
          HttpHeaderOptionResponseComputeV1.fromMap,
        ),
      ),
      responseHeadersToRemove: pulumi.decodeInput(
        map['responseHeadersToRemove'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
