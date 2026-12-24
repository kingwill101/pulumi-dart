// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination.dart';

/// Define the Connectors target endpoint.
class const DestinationConfig({
  /// The destinations for the key.
  final pulumi.Input<List<Destination>?>? destinations,

  /// The key is the destination identifier that is supported by the Connector.
  final pulumi.Input<String?>? key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<Destination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<Destination, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'key': ?key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(value, Destination.fromMap),
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
    );
  }
}
