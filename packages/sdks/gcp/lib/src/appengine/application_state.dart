// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_feature_settings.dart';
import 'application_iap.dart';
import 'application_url_dispatch_rule.dart';

/// Input properties used for looking up and filtering Application resources.
class const ApplicationState({
  /// Identifier of the app, usually `{PROJECT_ID}`
  final pulumi.Input<String?>? appId,

  /// The domain to authenticate users with when using App Engine's User API.
  final pulumi.Input<String?>? authDomain,

  /// The GCS bucket code is being stored in for this app.
  final pulumi.Input<String?>? codeBucket,

  /// The type of the Cloud Firestore or Cloud Datastore database associated with this application.
  /// Can be `CLOUD_FIRESTORE` or `CLOUD_DATASTORE_COMPATIBILITY` for new
  /// instances.  To support old instances, the value `CLOUD_DATASTORE` is accepted by the provider, but will be rejected by the API.
  /// To create a Cloud Firestore database without creating an App Engine application, use the
  /// `gcp.firestore.Database`
  /// resource instead.
  final pulumi.Input<String?>? databaseType,

  /// The GCS bucket content is being stored in for this app.
  final pulumi.Input<String?>? defaultBucket,

  /// The default hostname for this app.
  final pulumi.Input<String?>? defaultHostname,

  /// A block of optional settings to configure specific App Engine features. Structure is documented below.
  final pulumi.Input<ApplicationFeatureSettings?>? featureSettings,

  /// The GCR domain used for storing managed Docker images for this app.
  final pulumi.Input<String?>? gcrDomain,

  /// Settings for enabling Cloud Identity Aware Proxy. Structure is documented below.
  final pulumi.Input<ApplicationIap?>? iap,

  /// The [location](https://cloud.google.com/appengine/docs/locations)
  /// to serve the app from.
  final pulumi.Input<String?>? locationId,

  /// Unique name of the app, usually `apps/{PROJECT_ID}`
  final pulumi.Input<String?>? name,

  /// The project ID to create the application under.
  /// ~&gt;**NOTE:** GCP only accepts project ID, not project number. If you are using number,
  /// you may get a "Permission denied" error.
  final pulumi.Input<String?>? project,

  /// The serving status of the app.
  final pulumi.Input<String?>? servingStatus,

  /// A list of the SSL policy that will be applied. Each block has a `SSL_POLICY_UNSPECIFIED`, `DEFAULT`, and `MODERN` field.
  final pulumi.Input<String?>? sslPolicy,

  /// A list of dispatch rule blocks. Structure is documented below.
  final pulumi.Input<List<ApplicationUrlDispatchRule>?>? urlDispatchRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'authDomain': ?authDomain,
      'codeBucket': ?codeBucket,
      'databaseType': ?databaseType,
      'defaultBucket': ?defaultBucket,
      'defaultHostname': ?defaultHostname,
      'featureSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationFeatureSettings,
            Map<String, dynamic>
          >(featureSettings, (value) => value.toMap()),
      'gcrDomain': ?gcrDomain,
      'iap':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationIap,
            Map<String, dynamic>
          >(iap, (value) => value.toMap()),
      'locationId': ?locationId,
      'name': ?name,
      'project': ?project,
      'servingStatus': ?servingStatus,
      'sslPolicy': ?sslPolicy,
      'urlDispatchRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationUrlDispatchRule>,
            List<Map<String, dynamic>>
          >(
            urlDispatchRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationUrlDispatchRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      authDomain: pulumi.decodeOptionalInput(
        map['authDomain'],
        pulumi.decodeString,
      ),
      codeBucket: pulumi.decodeOptionalInput(
        map['codeBucket'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeOptionalInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      defaultBucket: pulumi.decodeOptionalInput(
        map['defaultBucket'],
        pulumi.decodeString,
      ),
      defaultHostname: pulumi.decodeOptionalInput(
        map['defaultHostname'],
        pulumi.decodeString,
      ),
      featureSettings: pulumi.decodeOptionalObjectInput(
        map['featureSettings'],
        ApplicationFeatureSettings.fromMap,
      ),
      gcrDomain: pulumi.decodeOptionalInput(
        map['gcrDomain'],
        pulumi.decodeString,
      ),
      iap: pulumi.decodeOptionalObjectInput(map['iap'], ApplicationIap.fromMap),
      locationId: pulumi.decodeOptionalInput(
        map['locationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      servingStatus: pulumi.decodeOptionalInput(
        map['servingStatus'],
        pulumi.decodeString,
      ),
      sslPolicy: pulumi.decodeOptionalInput(
        map['sslPolicy'],
        pulumi.decodeString,
      ),
      urlDispatchRules: pulumi.decodeOptionalInput(
        map['urlDispatchRules'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationUrlDispatchRule.fromMap),
      ),
    );
  }
}
