// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mqtt_destination_configuration.dart';

/// The type for a MQTT destination.
class const DatasetMqttDestination({
  /// The MQTT destination configuration.
  required final pulumi.Input<MqttDestinationConfiguration> configuration,

  /// The set of supported dataset destinations for an asset.
  /// Expected value is 'Mqtt'.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<
            MqttDestinationConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        MqttDestinationConfiguration.fromMap,
      ),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
