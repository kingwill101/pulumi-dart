// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config.dart';
import 'custom_connector_version_type.dart';
import 'destination_config.dart';

/// {@template pulumi_connectors_v1_custom_connector_version_args_doc}
/// The set of arguments for CustomConnectorVersion.
/// {@endtemplate}
/// {@macro pulumi_connectors_v1_custom_connector_version_args_doc}
class const CustomConnectorVersionArgs({
  /// Configuration for establishing the authentication to the connector destination.
  required final pulumi.Input<AuthConfig> authConfig,
  required final pulumi.Input<String> customConnectorId,

  /// Required. Identifier to assign to the CreateCustomConnectorVersion. Must be unique within scope of the parent resource.
  required final pulumi.Input<String> customConnectorVersionId,

  /// Configuration of the customConnector's destination.
  required final pulumi.Input<DestinationConfig> destinationConfig,

  /// Optional. Whether to enable backend destination config. This is the backend server that the connector connects to.
  final pulumi.Input<bool?>? enableBackendDestinationConfig,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? project,

  /// Optional. Location of the custom connector spec.
  final pulumi.Input<String?>? specLocation,

  /// Type of the customConnector.
  required final pulumi.Input<CustomConnectorVersionType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfig':
          pulumi.Input.mapInputValue<AuthConfig, Map<String, dynamic>>(
            authConfig,
            (value) => value.toMap(),
          ),
      'customConnectorId': customConnectorId,
      'customConnectorVersionId': customConnectorVersionId,
      'destinationConfig':
          pulumi.Input.mapInputValue<DestinationConfig, Map<String, dynamic>>(
            destinationConfig,
            (value) => value.toMap(),
          ),
      'enableBackendDestinationConfig': ?enableBackendDestinationConfig,
      'labels': ?labels,
      'project': ?project,
      'specLocation': ?specLocation,
      'type': pulumi.Input.mapInputValue<CustomConnectorVersionType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfig: pulumi.decodeObjectInput(
        map['authConfig'],
        AuthConfig.fromMap,
      ),
      customConnectorId: pulumi.decodeInput(
        map['customConnectorId'],
        pulumi.decodeString,
      ),
      customConnectorVersionId: pulumi.decodeInput(
        map['customConnectorVersionId'],
        pulumi.decodeString,
      ),
      destinationConfig: pulumi.decodeObjectInput(
        map['destinationConfig'],
        DestinationConfig.fromMap,
      ),
      enableBackendDestinationConfig: pulumi.decodeOptionalInput(
        map['enableBackendDestinationConfig'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      specLocation: pulumi.decodeOptionalInput(
        map['specLocation'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumInput(
        map['type'],
        CustomConnectorVersionType.fromValue,
      ),
    );
  }
}
