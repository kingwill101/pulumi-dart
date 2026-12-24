// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_state_store_destination_configuration.dart';

/// The type for a MQTT broker state store destination.
class const DatasetBrokerStateStoreDestination({
  /// The MQTT broker state store destination configuration.
  required final pulumi.Input<BrokerStateStoreDestinationConfiguration>
  configuration,

  /// The set of supported dataset destinations for an asset.
  /// Expected value is 'BrokerStateStore'.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<
            BrokerStateStoreDestinationConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        BrokerStateStoreDestinationConfiguration.fromMap,
      ),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
