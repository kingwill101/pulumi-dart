// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_configuration_network_private_service_connect.dart';

class const ConnectionConfigurationNetwork({
  /// Private Service Connect configuration for the connector.
  /// Structure is documented below.
  final pulumi.Input<ConnectionConfigurationNetworkPrivateServiceConnect?>?
  privateServiceConnect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateServiceConnect':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionConfigurationNetworkPrivateServiceConnect,
            Map<String, dynamic>
          >(privateServiceConnect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateServiceConnect: pulumi.decodeOptionalObjectInput(
        map['privateServiceConnect'],
        ConnectionConfigurationNetworkPrivateServiceConnect.fromMap,
      ),
    );
  }
}
