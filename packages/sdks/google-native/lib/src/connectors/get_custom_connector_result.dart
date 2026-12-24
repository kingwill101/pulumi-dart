// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCustomConnector.
class const GetCustomConnectorResult({
  /// Created time.
  final String? createTime,

  /// Type of the custom connector.
  final String? customConnectorType,

  /// Optional. Description of the resource.
  final String? description,

  /// Optional. Display name.
  final String? displayName,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final Map<String, String>? labels,

  /// Launch stage.
  final String? launchStage,

  /// Optional. Logo of the resource.
  final String? logo,

  /// Identifier. Resource name of the CustomConnector. Format: projects/{project}/locations/{location}/customConnectors/{connector}
  final String? name,

  /// Updated time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'customConnectorType': ?customConnectorType,
      'description': ?description,
      'displayName': ?displayName,
      'labels': ?labels,
      'launchStage': ?launchStage,
      'logo': ?logo,
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      customConnectorType: pulumi.decodeOptional(
        map['customConnectorType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      launchStage: pulumi.decodeOptional(
        map['launchStage'],
        pulumi.decodeString,
      ),
      logo: pulumi.decodeOptional(map['logo'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
