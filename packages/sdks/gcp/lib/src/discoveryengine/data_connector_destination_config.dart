// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_connector_destination_config_destination.dart';

class const DataConnectorDestinationConfig({
  /// The list of destinations for this configuration.
  /// Structure is documented below.
  final pulumi.Input<List<DataConnectorDestinationConfigDestination>?>?
  destinations,

  /// The key of the destination configuration, for example `url`.
  final pulumi.Input<String?>? key,

  /// Additional parameters for this destination config in structured json format.
  final pulumi.Input<String?>? params,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataConnectorDestinationConfigDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  DataConnectorDestinationConfigDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'key': ?key,
      'params': ?params,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          DataConnectorDestinationConfigDestination.fromMap,
        ),
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      params: pulumi.decodeOptionalInput(map['params'], pulumi.decodeString),
    );
  }
}
