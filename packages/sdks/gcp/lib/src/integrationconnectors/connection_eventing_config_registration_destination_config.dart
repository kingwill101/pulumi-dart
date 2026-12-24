// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_eventing_config_registration_destination_config_destination.dart';

class const ConnectionEventingConfigRegistrationDestinationConfig({
  /// destinations for the connection
  /// Structure is documented below.
  final pulumi.Input<
    List<ConnectionEventingConfigRegistrationDestinationConfigDestination>?
  >?
  destinations,

  /// Key for the connection
  final pulumi.Input<String?>? key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ConnectionEventingConfigRegistrationDestinationConfigDestination
            >,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionEventingConfigRegistrationDestinationConfigDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'key': ?key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionEventingConfigRegistrationDestinationConfigDestination
              .fromMap,
        ),
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
    );
  }
}
