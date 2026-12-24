// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_header_option.dart';

/// The request and response header transformations that take effect before the request is passed along to the selected backendService.
class const HttpHeaderAction({
  /// Headers to add to a matching request before forwarding the request to the backendService.
  final pulumi.Input<List<HttpHeaderOption>?>? requestHeadersToAdd,

  /// A list of header names for headers that need to be removed from the request before forwarding the request to the backendService.
  final pulumi.Input<List<String>?>? requestHeadersToRemove,

  /// Headers to add the response before sending the response back to the client.
  final pulumi.Input<List<HttpHeaderOption>?>? responseHeadersToAdd,

  /// A list of header names for headers that need to be removed from the response before sending the response back to the client.
  final pulumi.Input<List<String>?>? responseHeadersToRemove,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeadersToAdd':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpHeaderOption>,
            List<Map<String, dynamic>>
          >(
            requestHeadersToAdd,
            (value) =>
                pulumi.Input.encodeList<HttpHeaderOption, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'requestHeadersToRemove': ?requestHeadersToRemove,
      'responseHeadersToAdd':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpHeaderOption>,
            List<Map<String, dynamic>>
          >(
            responseHeadersToAdd,
            (value) =>
                pulumi.Input.encodeList<HttpHeaderOption, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'responseHeadersToRemove': ?responseHeadersToRemove,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeadersToAdd: pulumi.decodeOptionalInput(
        map['requestHeadersToAdd'],
        (value) => pulumi.decodeObjectList(value, HttpHeaderOption.fromMap),
      ),
      requestHeadersToRemove: pulumi.decodeOptionalInput(
        map['requestHeadersToRemove'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responseHeadersToAdd: pulumi.decodeOptionalInput(
        map['responseHeadersToAdd'],
        (value) => pulumi.decodeObjectList(value, HttpHeaderOption.fromMap),
      ),
      responseHeadersToRemove: pulumi.decodeOptionalInput(
        map['responseHeadersToRemove'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
