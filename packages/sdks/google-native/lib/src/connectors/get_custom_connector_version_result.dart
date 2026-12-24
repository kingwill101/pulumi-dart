// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_response.dart';
import 'destination_config_response.dart';

/// Result data returned by getCustomConnectorVersion.
class const GetCustomConnectorVersionResult({
  /// Configuration for establishing the authentication to the connector destination.
  final AuthConfigResponse? authConfig,

  /// Created time.
  final String? createTime,

  /// Configuration of the customConnector's destination.
  final DestinationConfigResponse? destinationConfig,

  /// Optional. Whether to enable backend destination config. This is the backend server that the connector connects to.
  final bool? enableBackendDestinationConfig,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final Map<String, String>? labels,

  /// Identifier. Resource name of the Version. Format: projects/{project}/locations/{location}/customConnectors/{custom_connector}/customConnectorVersions/{custom_connector_version}
  final String? name,

  /// Optional. Location of the custom connector spec.
  final String? specLocation,

  /// Type of the customConnector.
  final String? type,

  /// Updated time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfig': ?authConfig?.toMap(),
      'createTime': ?createTime,
      'destinationConfig': ?destinationConfig?.toMap(),
      'enableBackendDestinationConfig': ?enableBackendDestinationConfig,
      'labels': ?labels,
      'name': ?name,
      'specLocation': ?specLocation,
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfig: pulumi.decodeNullableObject(
        map['authConfig'],
        AuthConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      destinationConfig: pulumi.decodeNullableObject(
        map['destinationConfig'],
        DestinationConfigResponse.fromMap,
      ),
      enableBackendDestinationConfig: pulumi.decodeOptional(
        map['enableBackendDestinationConfig'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      specLocation: pulumi.decodeOptional(
        map['specLocation'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
