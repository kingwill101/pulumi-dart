// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_response.dart';

/// Endpoint message includes details of the Destination endpoint.
class const EndPointResponse({
  /// The URI of the Endpoint.
  required final pulumi.Input<String> endpointUri,

  /// List of Header to be added to the Endpoint.
  required final pulumi.Input<List<HeaderResponse>> headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointUri': endpointUri,
      'headers':
          pulumi.Input.mapInputValue<
            List<HeaderResponse>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<HeaderResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointUri: pulumi.decodeInput(map['endpointUri'], pulumi.decodeString),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(value, HeaderResponse.fromMap),
      ),
    );
  }
}
