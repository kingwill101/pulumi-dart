// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAdminSdkConfig.
class const GetAdminSdkConfigResult({
  /// The default Firebase Realtime Database URL.
  final String? databaseUrl,
  final String? id,

  /// The ID of the project's default GCP resource location.
  final String? locationId,

  /// The ID of the project in which the resource belongs.
  final String? project,

  /// The default Cloud Storage for Firebase storage bucket name.
  final String? storageBucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseUrl': ?databaseUrl,
      'id': ?id,
      'locationId': ?locationId,
      'project': ?project,
      'storageBucket': ?storageBucket,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseUrl: pulumi.decodeOptional(
        map['databaseUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locationId: pulumi.decodeOptional(map['locationId'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      storageBucket: pulumi.decodeOptional(
        map['storageBucket'],
        pulumi.decodeString,
      ),
    );
  }
}
