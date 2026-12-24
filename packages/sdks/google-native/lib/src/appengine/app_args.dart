// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_database_type.dart';
import 'app_serving_status.dart';
import 'feature_settings.dart';
import 'identity_aware_proxy.dart';
import 'url_dispatch_rule.dart';

/// {@template pulumi_appengine_v1_app_args_doc}
/// The set of arguments for App.
/// {@endtemplate}
/// {@macro pulumi_appengine_v1_app_args_doc}
class const AppArgs({
  /// Google Apps authentication domain that controls which users can access this application.Defaults to open access for any Google Account.
  final pulumi.Input<String?>? authDomain,

  /// The type of the Cloud Firestore or Cloud Datastore database associated with this application.
  final pulumi.Input<AppDatabaseType?>? databaseType,

  /// Cookie expiration policy for this application.
  final pulumi.Input<String?>? defaultCookieExpiration,

  /// HTTP path dispatch rules for requests to the application that do not explicitly target a service or version. Rules are order-dependent. Up to 20 dispatch rules can be supported.
  final pulumi.Input<List<UrlDispatchRule>?>? dispatchRules,

  /// The feature specific settings to be used in the application.
  final pulumi.Input<FeatureSettings?>? featureSettings,

  /// Additional Google Generated Customer Metadata, this field won't be provided by default and can be requested by setting the IncludeExtraData field in GetApplicationRequest
  final pulumi.Input<Map<String, String>?>? generatedCustomerMetadata,
  final pulumi.Input<IdentityAwareProxy?>? iap,

  /// Identifier of the Application resource. This identifier is equivalent to the project ID of the Google Cloud Platform project where you want to deploy your application. Example: myapp.
  final pulumi.Input<String?>? id,

  /// Location from which this application runs. Application instances run out of the data centers in the specified location, which is also where all of the application's end user content is stored.Defaults to us-central.View the list of supported locations (https://cloud.google.com/appengine/docs/locations).
  final pulumi.Input<String?>? location,

  /// The service account associated with the application. This is the app-level default identity. If no identity provided during create version, Admin API will fallback to this one.
  final pulumi.Input<String?>? serviceAccount,

  /// Serving status of this application.
  final pulumi.Input<AppServingStatus?>? servingStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authDomain': ?authDomain,
      'databaseType':
          ?pulumi.Input.mapOptionalInputValue<AppDatabaseType, String>(
            databaseType,
            (value) => value.wireValue,
          ),
      'defaultCookieExpiration': ?defaultCookieExpiration,
      'dispatchRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<UrlDispatchRule>,
            List<Map<String, dynamic>>
          >(
            dispatchRules,
            (value) =>
                pulumi.Input.encodeList<UrlDispatchRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'featureSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSettings,
            Map<String, dynamic>
          >(featureSettings, (value) => value.toMap()),
      'generatedCustomerMetadata': ?generatedCustomerMetadata,
      'iap':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityAwareProxy,
            Map<String, dynamic>
          >(iap, (value) => value.toMap()),
      'id': ?id,
      'location': ?location,
      'serviceAccount': ?serviceAccount,
      'servingStatus':
          ?pulumi.Input.mapOptionalInputValue<AppServingStatus, String>(
            servingStatus,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authDomain: pulumi.decodeOptionalInput(
        map['authDomain'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeEnumOptionalInput(
        map['databaseType'],
        AppDatabaseType.fromValue,
      ),
      defaultCookieExpiration: pulumi.decodeOptionalInput(
        map['defaultCookieExpiration'],
        pulumi.decodeString,
      ),
      dispatchRules: pulumi.decodeOptionalInput(
        map['dispatchRules'],
        (value) => pulumi.decodeObjectList(value, UrlDispatchRule.fromMap),
      ),
      featureSettings: pulumi.decodeOptionalObjectInput(
        map['featureSettings'],
        FeatureSettings.fromMap,
      ),
      generatedCustomerMetadata: pulumi.decodeOptionalInput(
        map['generatedCustomerMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      iap: pulumi.decodeOptionalObjectInput(
        map['iap'],
        IdentityAwareProxy.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      servingStatus: pulumi.decodeEnumOptionalInput(
        map['servingStatus'],
        AppServingStatus.fromValue,
      ),
    );
  }
}
