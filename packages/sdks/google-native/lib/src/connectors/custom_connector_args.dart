// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_connector_custom_connector_type.dart';

/// {@template pulumi_connectors_v1_custom_connector_args_doc}
/// The set of arguments for CustomConnector.
/// {@endtemplate}
/// {@macro pulumi_connectors_v1_custom_connector_args_doc}
class const CustomConnectorArgs({
  /// Required. Identifier to assign to the CreateCustomConnector. Must be unique within scope of the parent resource.
  required final pulumi.Input<String> customConnectorId,

  /// Type of the custom connector.
  required final pulumi.Input<CustomConnectorCustomConnectorType>
  customConnectorType,

  /// Optional. Description of the resource.
  final pulumi.Input<String?>? description,

  /// Optional. Display name.
  final pulumi.Input<String?>? displayName,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final pulumi.Input<Map<String, String>?>? labels,

  /// Optional. Logo of the resource.
  final pulumi.Input<String?>? logo,

  /// Identifier. Resource name of the CustomConnector. Format: projects/{project}/locations/{location}/customConnectors/{connector}
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customConnectorId': customConnectorId,
      'customConnectorType':
          pulumi.Input.mapInputValue<
            CustomConnectorCustomConnectorType,
            String
          >(customConnectorType, (value) => value.wireValue),
      'description': ?description,
      'displayName': ?displayName,
      'labels': ?labels,
      'logo': ?logo,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customConnectorId: pulumi.decodeInput(
        map['customConnectorId'],
        pulumi.decodeString,
      ),
      customConnectorType: pulumi.decodeEnumInput(
        map['customConnectorType'],
        CustomConnectorCustomConnectorType.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      logo: pulumi.decodeOptionalInput(map['logo'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
