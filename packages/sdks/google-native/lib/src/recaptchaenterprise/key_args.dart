// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recaptchaenterprise_v1_android_key_settings.dart';
import 'google_cloud_recaptchaenterprise_v1_ioskey_settings.dart';
import 'google_cloud_recaptchaenterprise_v1_testing_options.dart';
import 'google_cloud_recaptchaenterprise_v1_waf_settings.dart';
import 'google_cloud_recaptchaenterprise_v1_web_key_settings.dart';

/// {@template pulumi_recaptchaenterprise_v1_key_args_doc}
/// The set of arguments for Key.
/// {@endtemplate}
/// {@macro pulumi_recaptchaenterprise_v1_key_args_doc}
class const KeyArgs({
  /// Settings for keys that can be used by Android apps.
  final pulumi.Input<GoogleCloudRecaptchaenterpriseV1AndroidKeySettings?>?
  androidSettings,

  /// Human-readable display name of this key. Modifiable by user.
  required final pulumi.Input<String> displayName,

  /// Settings for keys that can be used by iOS apps.
  final pulumi.Input<GoogleCloudRecaptchaenterpriseV1IOSKeySettings?>?
  iosSettings,

  /// Optional. See [Creating and managing labels] (https://cloud.google.com/recaptcha-enterprise/docs/labels).
  final pulumi.Input<Map<String, String>?>? labels,

  /// Identifier. The resource name for the Key in the format `projects/{project}/keys/{key}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. Options for user acceptance testing.
  final pulumi.Input<GoogleCloudRecaptchaenterpriseV1TestingOptions?>?
  testingOptions,

  /// Optional. Settings for WAF
  final pulumi.Input<GoogleCloudRecaptchaenterpriseV1WafSettings?>? wafSettings,

  /// Settings for keys that can be used by websites.
  final pulumi.Input<GoogleCloudRecaptchaenterpriseV1WebKeySettings?>?
  webSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecaptchaenterpriseV1AndroidKeySettings,
            Map<String, dynamic>
          >(androidSettings, (value) => value.toMap()),
      'displayName': displayName,
      'iosSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecaptchaenterpriseV1IOSKeySettings,
            Map<String, dynamic>
          >(iosSettings, (value) => value.toMap()),
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'testingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecaptchaenterpriseV1TestingOptions,
            Map<String, dynamic>
          >(testingOptions, (value) => value.toMap()),
      'wafSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecaptchaenterpriseV1WafSettings,
            Map<String, dynamic>
          >(wafSettings, (value) => value.toMap()),
      'webSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecaptchaenterpriseV1WebKeySettings,
            Map<String, dynamic>
          >(webSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidSettings: pulumi.decodeOptionalObjectInput(
        map['androidSettings'],
        GoogleCloudRecaptchaenterpriseV1AndroidKeySettings.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      iosSettings: pulumi.decodeOptionalObjectInput(
        map['iosSettings'],
        GoogleCloudRecaptchaenterpriseV1IOSKeySettings.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      testingOptions: pulumi.decodeOptionalObjectInput(
        map['testingOptions'],
        GoogleCloudRecaptchaenterpriseV1TestingOptions.fromMap,
      ),
      wafSettings: pulumi.decodeOptionalObjectInput(
        map['wafSettings'],
        GoogleCloudRecaptchaenterpriseV1WafSettings.fromMap,
      ),
      webSettings: pulumi.decodeOptionalObjectInput(
        map['webSettings'],
        GoogleCloudRecaptchaenterpriseV1WebKeySettings.fromMap,
      ),
    );
  }
}
