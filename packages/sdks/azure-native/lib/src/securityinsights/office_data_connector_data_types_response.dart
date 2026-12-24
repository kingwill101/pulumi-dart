// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'office_data_connector_data_types_response_exchange.dart';
import 'office_data_connector_data_types_response_share_point.dart';
import 'office_data_connector_data_types_response_teams.dart';

/// The available data types for office data connector.
class const OfficeDataConnectorDataTypesResponse({
  /// Exchange data type connection.
  required final pulumi.Input<OfficeDataConnectorDataTypesResponseExchange>
  exchange,

  /// SharePoint data type connection.
  required final pulumi.Input<OfficeDataConnectorDataTypesResponseSharePoint>
  sharePoint,

  /// Teams data type connection.
  required final pulumi.Input<OfficeDataConnectorDataTypesResponseTeams> teams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exchange':
          pulumi.Input.mapInputValue<
            OfficeDataConnectorDataTypesResponseExchange,
            Map<String, dynamic>
          >(exchange, (value) => value.toMap()),
      'sharePoint':
          pulumi.Input.mapInputValue<
            OfficeDataConnectorDataTypesResponseSharePoint,
            Map<String, dynamic>
          >(sharePoint, (value) => value.toMap()),
      'teams':
          pulumi.Input.mapInputValue<
            OfficeDataConnectorDataTypesResponseTeams,
            Map<String, dynamic>
          >(teams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exchange: pulumi.decodeObjectInput(
        map['exchange'],
        OfficeDataConnectorDataTypesResponseExchange.fromMap,
      ),
      sharePoint: pulumi.decodeObjectInput(
        map['sharePoint'],
        OfficeDataConnectorDataTypesResponseSharePoint.fromMap,
      ),
      teams: pulumi.decodeObjectInput(
        map['teams'],
        OfficeDataConnectorDataTypesResponseTeams.fromMap,
      ),
    );
  }
}
