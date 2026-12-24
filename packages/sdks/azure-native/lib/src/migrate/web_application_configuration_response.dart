// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_store_details_response.dart';

/// Class for web application configurations.
class const WebApplicationConfigurationResponse({
  /// Gets or sets the configuration file path.
  final pulumi.Input<String?>? filePath,

  /// Gets the ID.
  required final pulumi.Input<String> id,

  /// Gets or sets the identifier for the configuration.
  final pulumi.Input<String?>? identifier,

  /// Gets or sets a value indicating whether the configuration is edited or not by the user.
  final pulumi.Input<bool?>? isDeploymentTimeEditable,

  /// Gets or sets the configuration local file path.
  final pulumi.Input<String?>? localFilePath,

  /// Gets or sets the configuration name.
  final pulumi.Input<String?>? name,
  final pulumi.Input<SecretStoreDetailsResponse?>? secretStoreDetails,

  /// Gets or sets the configuration section in the file.
  final pulumi.Input<String?>? section,

  /// Gets or sets the configuration target file path.
  final pulumi.Input<String?>? targetFilePath,

  /// Gets or sets the configuration type.
  final pulumi.Input<String?>? type,

  /// Gets or sets the configuration value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filePath': ?filePath,
      'id': id,
      'identifier': ?identifier,
      'isDeploymentTimeEditable': ?isDeploymentTimeEditable,
      'localFilePath': ?localFilePath,
      'name': ?name,
      'secretStoreDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStoreDetailsResponse,
            Map<String, dynamic>
          >(secretStoreDetails, (value) => value.toMap()),
      'section': ?section,
      'targetFilePath': ?targetFilePath,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filePath: pulumi.decodeOptionalInput(
        map['filePath'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      isDeploymentTimeEditable: pulumi.decodeOptionalInput(
        map['isDeploymentTimeEditable'],
        pulumi.decodeBool,
      ),
      localFilePath: pulumi.decodeOptionalInput(
        map['localFilePath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secretStoreDetails: pulumi.decodeOptionalObjectInput(
        map['secretStoreDetails'],
        SecretStoreDetailsResponse.fromMap,
      ),
      section: pulumi.decodeOptionalInput(map['section'], pulumi.decodeString),
      targetFilePath: pulumi.decodeOptionalInput(
        map['targetFilePath'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
