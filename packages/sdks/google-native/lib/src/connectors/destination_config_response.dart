// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination_response.dart';

/// Define the Connectors target endpoint.
class const DestinationConfigResponse({
  /// The destinations for the key.
  required final pulumi.Input<List<DestinationResponse>> destinations,

  /// The key is the destination identifier that is supported by the Connector.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          pulumi.Input.mapInputValue<
            List<DestinationResponse>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  DestinationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'key': key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(value, DestinationResponse.fromMap),
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
