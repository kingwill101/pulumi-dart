// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tidata_connector_data_types_response_indicators.dart';

/// The available data types for TI (Threat Intelligence) data connector.
class const TIDataConnectorDataTypesResponse({
  /// Data type for indicators connection.
  required final pulumi.Input<TIDataConnectorDataTypesResponseIndicators>
  indicators,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indicators':
          pulumi.Input.mapInputValue<
            TIDataConnectorDataTypesResponseIndicators,
            Map<String, dynamic>
          >(indicators, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indicators: pulumi.decodeObjectInput(
        map['indicators'],
        TIDataConnectorDataTypesResponseIndicators.fromMap,
      ),
    );
  }
}
