// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectors_v1_get_custom_connector_version_args_doc}
/// Arguments for getCustomConnectorVersion.
/// {@endtemplate}
/// {@macro pulumi_connectors_v1_get_custom_connector_version_args_doc}
class const GetCustomConnectorVersionArgs({
  required final pulumi.Input<String> customConnectorId,
  required final pulumi.Input<String> customConnectorVersionId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customConnectorId': customConnectorId,
      'customConnectorVersionId': customConnectorVersionId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customConnectorId: pulumi.decodeInput(
        map['customConnectorId'],
        pulumi.decodeString,
      ),
      customConnectorVersionId: pulumi.decodeInput(
        map['customConnectorVersionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
