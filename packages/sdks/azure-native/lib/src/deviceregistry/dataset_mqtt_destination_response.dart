// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mqtt_destination_configuration_response.dart';

/// The type for a MQTT destination.
class const DatasetMqttDestinationResponse({
  /// The MQTT destination configuration.
  required final pulumi.Input<MqttDestinationConfigurationResponse>
  configuration,

  /// The set of supported dataset destinations for an asset.
  /// Expected value is 'Mqtt'.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<
            MqttDestinationConfigurationResponse,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        MqttDestinationConfigurationResponse.fromMap,
      ),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
