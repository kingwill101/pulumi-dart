// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_destination_config_destination.dart';

class const ConnectionDestinationConfig({
  /// The destinations for the key.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionDestinationConfigDestination>?>?
  destinations,

  /// The key is the destination identifier that is supported by the Connector.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionDestinationConfigDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionDestinationConfigDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'key': key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionDestinationConfigDestination.fromMap,
        ),
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
