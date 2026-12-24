// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tidata_connector_data_types_indicators.dart';

/// The available data types for TI (Threat Intelligence) data connector.
class const TIDataConnectorDataTypes({
  /// Data type for indicators connection.
  required final pulumi.Input<TIDataConnectorDataTypesIndicators> indicators,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indicators':
          pulumi.Input.mapInputValue<
            TIDataConnectorDataTypesIndicators,
            Map<String, dynamic>
          >(indicators, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indicators: pulumi.decodeObjectInput(
        map['indicators'],
        TIDataConnectorDataTypesIndicators.fromMap,
      ),
    );
  }
}
