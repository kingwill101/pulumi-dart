// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_impact_get_connector_args_doc}
/// Arguments for getConnector.
/// {@endtemplate}
/// {@macro pulumi_impact_get_connector_args_doc}
class const GetConnectorArgs({
  /// The name of the connector
  required final pulumi.Input<String> connectorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectorName': connectorName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorName: pulumi.decodeInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
    );
  }
}
