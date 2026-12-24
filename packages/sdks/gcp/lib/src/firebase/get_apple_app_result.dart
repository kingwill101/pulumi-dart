// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAppleApp.
class const GetAppleAppResult({
  final String? apiKeyId,

  /// Immutable. The globally unique, Firebase-assigned identifier of the App.
  /// This identifier should be treated as an opaque token, as the data format is not specified.
  final String? appId,

  /// The automatically generated Apple ID assigned to the Apple app by Apple in the Apple App Store.
  final String? appStoreId,

  /// The canonical bundle ID of the Apple app as it would appear in the Apple AppStore.
  final String? bundleId,
  final String? deletionPolicy,

  /// The user-assigned display name of the App.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The fully qualified resource name of the App, for example:
  /// projects/projectId/iosApps/appId
  final String? name,
  final String? project,

  /// The Apple Developer Team ID associated with the App in the App Store.
  final String? teamId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyId': ?apiKeyId,
      'appId': ?appId,
      'appStoreId': ?appStoreId,
      'bundleId': ?bundleId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'project': ?project,
      'teamId': ?teamId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyId: pulumi.decodeOptional(map['apiKeyId'], pulumi.decodeString),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      appStoreId: pulumi.decodeOptional(map['appStoreId'], pulumi.decodeString),
      bundleId: pulumi.decodeOptional(map['bundleId'], pulumi.decodeString),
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
      teamId: pulumi.decodeOptional(map['teamId'], pulumi.decodeString),
    );
  }
}
