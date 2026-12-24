// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectors_v1_get_custom_connector_args_doc}
/// Arguments for getCustomConnector.
/// {@endtemplate}
/// {@macro pulumi_connectors_v1_get_custom_connector_args_doc}
class const GetCustomConnectorArgs({
  required final pulumi.Input<String> customConnectorId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customConnectorId': customConnectorId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customConnectorId: pulumi.decodeInput(
        map['customConnectorId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
