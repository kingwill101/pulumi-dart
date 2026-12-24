// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_connector_configuration_azure.dart';

class const ConnectorConnectorConfiguration({
  /// Configuration for an Azure connector. See `azure` Block below.
  final pulumi.Input<ConnectorConnectorConfigurationAzure?>? azure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azure':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorConnectorConfigurationAzure,
            Map<String, dynamic>
          >(azure, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azure: pulumi.decodeOptionalObjectInput(
        map['azure'],
        ConnectorConnectorConfigurationAzure.fromMap,
      ),
    );
  }
}
