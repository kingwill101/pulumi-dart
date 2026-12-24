// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_configuration_asset.dart';
import 'connection_configuration_authentication.dart';
import 'connection_configuration_endpoint.dart';
import 'connection_configuration_network.dart';

class const ConnectionConfiguration({
  /// Asset configuration for the connector.
  /// Structure is documented below.
  required final pulumi.Input<ConnectionConfigurationAsset> asset,

  /// Authentication configuration for the connector.
  /// Structure is documented below.
  final pulumi.Input<ConnectionConfigurationAuthentication?>? authentication,

  /// The ID of the connector. Possible values include `google-alloydb`, `google-cloudsql-mysql`,
  /// `google-cloudsql-postgres`, and other connector IDs supported by the BigQuery Connector framework.
  required final pulumi.Input<String> connectorId,

  /// Endpoint configuration for the connector.
  /// Structure is documented below.
  final pulumi.Input<ConnectionConfigurationEndpoint?>? endpoint,

  /// Network configuration for the connector.
  /// Structure is documented below.
  final pulumi.Input<ConnectionConfigurationNetwork?>? network,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asset':
          pulumi.Input.mapInputValue<
            ConnectionConfigurationAsset,
            Map<String, dynamic>
          >(asset, (value) => value.toMap()),
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionConfigurationAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'connectorId': connectorId,
      'endpoint':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionConfigurationEndpoint,
            Map<String, dynamic>
          >(endpoint, (value) => value.toMap()),
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionConfigurationNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asset: pulumi.decodeObjectInput(
        map['asset'],
        ConnectionConfigurationAsset.fromMap,
      ),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        ConnectionConfigurationAuthentication.fromMap,
      ),
      connectorId: pulumi.decodeInput(map['connectorId'], pulumi.decodeString),
      endpoint: pulumi.decodeOptionalObjectInput(
        map['endpoint'],
        ConnectionConfigurationEndpoint.fromMap,
      ),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        ConnectionConfigurationNetwork.fromMap,
      ),
    );
  }
}
