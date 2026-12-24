// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWebApp.
class const GetWebAppResult({
  final String? apiKeyId,

  /// Immutable. The globally unique, Firebase-assigned identifier of the App.
  /// This identifier should be treated as an opaque token, as the data format is not specified.
  final String? appId,
  final List<String>? appUrls,
  final String? deletionPolicy,
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The fully qualified resource name of the App, for example:
  /// projects/projectId/webApps/appId
  final String? name,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyId': ?apiKeyId,
      'appId': ?appId,
      'appUrls': ?appUrls,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyId: pulumi.decodeOptional(map['apiKeyId'], pulumi.decodeString),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      appUrls: pulumi.decodeOptional(
        map['appUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
