// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWebAppConfig.
class const GetWebAppConfigResult({
  /// The API key associated with the web App.
  final String? apiKey,

  /// The domain Firebase Auth configures for OAuth redirects, in the format:
  /// projectId.firebaseapp.com
  final String? authDomain,

  /// The default Firebase Realtime Database URL.
  final String? databaseUrl,
  final String? id,

  /// The ID of the project's default GCP resource location. The location is one of the available GCP resource
  /// locations.
  /// This field is omitted if the default GCP resource location has not been finalized yet. To set your project's
  /// default GCP resource location, call defaultLocation.finalize after you add Firebase services to your project.
  final String? locationId,

  /// The unique Google-assigned identifier of the Google Analytics web stream associated with the Firebase Web App.
  /// Firebase SDKs use this ID to interact with Google Analytics APIs.
  /// This field is only present if the App is linked to a web stream in a Google Analytics App + Web property.
  /// Learn more about this ID and Google Analytics web streams in the Analytics documentation.
  /// To generate a measurementId and link the Web App with a Google Analytics web stream,
  /// call projects.addGoogleAnalytics.
  final String? measurementId,

  /// The sender ID for use with Firebase Cloud Messaging.
  final String? messagingSenderId,
  final String? project,

  /// The default Cloud Storage for Firebase storage bucket name.
  final String? storageBucket,
  final String? webAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'authDomain': ?authDomain,
      'databaseUrl': ?databaseUrl,
      'id': ?id,
      'locationId': ?locationId,
      'measurementId': ?measurementId,
      'messagingSenderId': ?messagingSenderId,
      'project': ?project,
      'storageBucket': ?storageBucket,
      'webAppId': ?webAppId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptional(map['apiKey'], pulumi.decodeString),
      authDomain: pulumi.decodeOptional(map['authDomain'], pulumi.decodeString),
      databaseUrl: pulumi.decodeOptional(
        map['databaseUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locationId: pulumi.decodeOptional(map['locationId'], pulumi.decodeString),
      measurementId: pulumi.decodeOptional(
        map['measurementId'],
        pulumi.decodeString,
      ),
      messagingSenderId: pulumi.decodeOptional(
        map['messagingSenderId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      storageBucket: pulumi.decodeOptional(
        map['storageBucket'],
        pulumi.decodeString,
      ),
      webAppId: pulumi.decodeOptional(map['webAppId'], pulumi.decodeString),
    );
  }
}
