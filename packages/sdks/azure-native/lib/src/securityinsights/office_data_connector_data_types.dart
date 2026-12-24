// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'office_data_connector_data_types_exchange.dart';
import 'office_data_connector_data_types_share_point.dart';
import 'office_data_connector_data_types_teams.dart';

/// The available data types for office data connector.
class const OfficeDataConnectorDataTypes({
  /// Exchange data type connection.
  required final pulumi.Input<OfficeDataConnectorDataTypesExchange> exchange,

  /// SharePoint data type connection.
  required final pulumi.Input<OfficeDataConnectorDataTypesSharePoint>
  sharePoint,

  /// Teams data type connection.
  required final pulumi.Input<OfficeDataConnectorDataTypesTeams> teams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exchange':
          pulumi.Input.mapInputValue<
            OfficeDataConnectorDataTypesExchange,
            Map<String, dynamic>
          >(exchange, (value) => value.toMap()),
      'sharePoint':
          pulumi.Input.mapInputValue<
            OfficeDataConnectorDataTypesSharePoint,
            Map<String, dynamic>
          >(sharePoint, (value) => value.toMap()),
      'teams':
          pulumi.Input.mapInputValue<
            OfficeDataConnectorDataTypesTeams,
            Map<String, dynamic>
          >(teams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exchange: pulumi.decodeObjectInput(
        map['exchange'],
        OfficeDataConnectorDataTypesExchange.fromMap,
      ),
      sharePoint: pulumi.decodeObjectInput(
        map['sharePoint'],
        OfficeDataConnectorDataTypesSharePoint.fromMap,
      ),
      teams: pulumi.decodeObjectInput(
        map['teams'],
        OfficeDataConnectorDataTypesTeams.fromMap,
      ),
    );
  }
}
