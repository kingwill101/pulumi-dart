// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'messaging_endpoint.dart';

/// The namespace messaging endpoints model.
class const Messaging({
  /// Dictionary of messaging endpoints.
  final pulumi.Input<Map<String, MessagingEndpoint>?>? endpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, MessagingEndpoint>,
            Map<String, Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeMapValues<
                  MessagingEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectMap(value, MessagingEndpoint.fromMap),
      ),
    );
  }
}
