// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'premium_mdti_data_connector_data_types_response_connector.dart';

/// The available data types for Microsoft Defender for Threat Intelligence Premium data connector.
class const PremiumMdtiDataConnectorDataTypesResponse({
  /// Data type for Microsoft Defender for Threat Intelligence Premium data connector.
  required final pulumi.Input<
    PremiumMdtiDataConnectorDataTypesResponseConnector
  >
  connector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connector':
          pulumi.Input.mapInputValue<
            PremiumMdtiDataConnectorDataTypesResponseConnector,
            Map<String, dynamic>
          >(connector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connector: pulumi.decodeObjectInput(
        map['connector'],
        PremiumMdtiDataConnectorDataTypesResponseConnector.fromMap,
      ),
    );
  }
}
