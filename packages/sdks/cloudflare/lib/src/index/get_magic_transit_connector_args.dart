// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_connector_filter.dart';

/// {@template pulumi_index_get_magic_transit_connector_get_magic_transit_connector_args_doc}
/// Arguments for getMagicTransitConnector.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_transit_connector_get_magic_transit_connector_args_doc}
class const GetMagicTransitConnectorArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? connectorId,
  final pulumi.Input<GetMagicTransitConnectorFilter?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'connectorId': ?connectorId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetMagicTransitConnectorFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      connectorId: pulumi.decodeOptionalInput(
        map['connectorId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetMagicTransitConnectorFilter.fromMap,
      ),
    );
  }
}
