// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dataflow Destination Operation properties
class const DataflowDestinationOperationSettingsResponse({
  /// Destination location, can be a topic or table name. Supports dynamic values with $topic, $systemProperties, $userProperties, $payload, $context, and $subscription.
  required final pulumi.Input<String> dataDestination,

  /// Reference to the Endpoint CR. Can be of Broker, Kafka, Fabric, ADLS, ADX type.
  required final pulumi.Input<String> endpointRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDestination': dataDestination,
      'endpointRef': endpointRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDestination: pulumi.decodeInput(
        map['dataDestination'],
        pulumi.decodeString,
      ),
      endpointRef: pulumi.decodeInput(map['endpointRef'], pulumi.decodeString),
    );
  }
}
