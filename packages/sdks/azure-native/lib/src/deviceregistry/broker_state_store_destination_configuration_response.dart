// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration for a MQTT broker state store destination.
class const BrokerStateStoreDestinationConfigurationResponse({
  /// The MQTT broker state store destination key.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(key: pulumi.decodeInput(map['key'], pulumi.decodeString));
  }
}
