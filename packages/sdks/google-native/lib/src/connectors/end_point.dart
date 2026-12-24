// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header.dart';

/// Endpoint message includes details of the Destination endpoint.
class const EndPoint({
  /// The URI of the Endpoint.
  final pulumi.Input<String?>? endpointUri,

  /// List of Header to be added to the Endpoint.
  final pulumi.Input<List<Header>?>? headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointUri': ?endpointUri,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<Header>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) => pulumi.Input.encodeList<Header, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(value, Header.fromMap),
      ),
    );
  }
}
