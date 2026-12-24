// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAppleAppConfig.
class const GetAppleAppConfigResult({
  final String? appId,

  /// The content of the XML configuration file as a base64-encoded string.
  final String? configFileContents,

  /// The filename that the configuration artifact for the IosApp is typically saved as.
  final String? configFilename,
  final String? id,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'configFileContents': ?configFileContents,
      'configFilename': ?configFilename,
      'id': ?id,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      configFileContents: pulumi.decodeOptional(
        map['configFileContents'],
        pulumi.decodeString,
      ),
      configFilename: pulumi.decodeOptional(
        map['configFilename'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
