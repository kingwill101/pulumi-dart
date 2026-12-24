// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'messaging_endpoint_response.dart';

/// The namespace messaging endpoints model.
class const MessagingResponse({
  /// Dictionary of messaging endpoints.
  final pulumi.Input<Map<String, MessagingEndpointResponse>?>? endpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, MessagingEndpointResponse>,
            Map<String, Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeMapValues<
                  MessagingEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectMap(value, MessagingEndpointResponse.fromMap),
      ),
    );
  }
}
