// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_settings_response_appengine_v1beta.dart';
import 'identity_aware_proxy_response_appengine_v1beta.dart';
import 'url_dispatch_rule_response_appengine_v1beta.dart';

/// Result data returned by getApp.
class const GetAppAppengineV1betaResult({
  /// Google Apps authentication domain that controls which users can access this application.Defaults to open access for any Google Account.
  final String? authDomain,

  /// Google Cloud Storage bucket that can be used for storing files associated with this application. This bucket is associated with the application and can be used by the gcloud deployment commands.
  final String? codeBucket,

  /// The type of the Cloud Firestore or Cloud Datastore database associated with this application.
  final String? databaseType,

  /// Google Cloud Storage bucket that can be used by this application to store content.
  final String? defaultBucket,

  /// Cookie expiration policy for this application.
  final String? defaultCookieExpiration,

  /// Hostname used to reach this application, as resolved by App Engine.
  final String? defaultHostname,

  /// HTTP path dispatch rules for requests to the application that do not explicitly target a service or version. Rules are order-dependent. Up to 20 dispatch rules can be supported.
  final List<UrlDispatchRuleResponseAppengineV1beta>? dispatchRules,

  /// The feature specific settings to be used in the application.
  final FeatureSettingsResponseAppengineV1beta? featureSettings,

  /// The Google Container Registry domain used for storing managed build docker images for this application.
  final String? gcrDomain,

  /// Additional Google Generated Customer Metadata, this field won't be provided by default and can be requested by setting the IncludeExtraData field in GetApplicationRequest
  final Map<String, String>? generatedCustomerMetadata,
  final IdentityAwareProxyResponseAppengineV1beta? iap,

  /// Location from which this application runs. Application instances run out of the data centers in the specified location, which is also where all of the application's end user content is stored.Defaults to us-central.View the list of supported locations (https://cloud.google.com/appengine/docs/locations).
  final String? location,

  /// Full path to the Application resource in the API. Example: apps/myapp.
  final String? name,

  /// The service account associated with the application. This is the app-level default identity. If no identity provided during create version, Admin API will fallback to this one.
  final String? serviceAccount,

  /// Serving status of this application.
  final String? servingStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authDomain': ?authDomain,
      'codeBucket': ?codeBucket,
      'databaseType': ?databaseType,
      'defaultBucket': ?defaultBucket,
      'defaultCookieExpiration': ?defaultCookieExpiration,
      'defaultHostname': ?defaultHostname,
      'dispatchRules': ?switch (dispatchRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            UrlDispatchRuleResponseAppengineV1beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'featureSettings': ?featureSettings?.toMap(),
      'gcrDomain': ?gcrDomain,
      'generatedCustomerMetadata': ?generatedCustomerMetadata,
      'iap': ?iap?.toMap(),
      'location': ?location,
      'name': ?name,
      'serviceAccount': ?serviceAccount,
      'servingStatus': ?servingStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authDomain: pulumi.decodeOptional(map['authDomain'], pulumi.decodeString),
      codeBucket: pulumi.decodeOptional(map['codeBucket'], pulumi.decodeString),
      databaseType: pulumi.decodeOptional(
        map['databaseType'],
        pulumi.decodeString,
      ),
      defaultBucket: pulumi.decodeOptional(
        map['defaultBucket'],
        pulumi.decodeString,
      ),
      defaultCookieExpiration: pulumi.decodeOptional(
        map['defaultCookieExpiration'],
        pulumi.decodeString,
      ),
      defaultHostname: pulumi.decodeOptional(
        map['defaultHostname'],
        pulumi.decodeString,
      ),
      dispatchRules: pulumi.decodeOptional(
        map['dispatchRules'],
        (value) => pulumi.decodeObjectList(
          value,
          UrlDispatchRuleResponseAppengineV1beta.fromMap,
        ),
      ),
      featureSettings: pulumi.decodeNullableObject(
        map['featureSettings'],
        FeatureSettingsResponseAppengineV1beta.fromMap,
      ),
      gcrDomain: pulumi.decodeOptional(map['gcrDomain'], pulumi.decodeString),
      generatedCustomerMetadata: pulumi.decodeOptional(
        map['generatedCustomerMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      iap: pulumi.decodeNullableObject(
        map['iap'],
        IdentityAwareProxyResponseAppengineV1beta.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      servingStatus: pulumi.decodeOptional(
        map['servingStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
