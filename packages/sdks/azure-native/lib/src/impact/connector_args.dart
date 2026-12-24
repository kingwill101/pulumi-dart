// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_properties.dart';

/// {@template pulumi_impact_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_impact_connector_args_doc}
class const ConnectorArgs({
  /// The name of the connector
  final pulumi.Input<String?>? connectorName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ConnectorProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorName': ?connectorName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConnectorProperties.fromMap,
      ),
    );
  }
}
