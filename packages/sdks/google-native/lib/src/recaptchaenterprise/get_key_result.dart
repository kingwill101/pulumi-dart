// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recaptchaenterprise_v1_android_key_settings_response.dart';
import 'google_cloud_recaptchaenterprise_v1_ioskey_settings_response.dart';
import 'google_cloud_recaptchaenterprise_v1_testing_options_response.dart';
import 'google_cloud_recaptchaenterprise_v1_waf_settings_response.dart';
import 'google_cloud_recaptchaenterprise_v1_web_key_settings_response.dart';

/// Result data returned by getKey.
class const GetKeyResult({
  /// Settings for keys that can be used by Android apps.
  final GoogleCloudRecaptchaenterpriseV1AndroidKeySettingsResponse?
  androidSettings,

  /// The timestamp corresponding to the creation of this key.
  final String? createTime,

  /// Human-readable display name of this key. Modifiable by user.
  final String? displayName,

  /// Settings for keys that can be used by iOS apps.
  final GoogleCloudRecaptchaenterpriseV1IOSKeySettingsResponse? iosSettings,

  /// Optional. See [Creating and managing labels] (https://cloud.google.com/recaptcha-enterprise/docs/labels).
  final Map<String, String>? labels,

  /// Identifier. The resource name for the Key in the format `projects/{project}/keys/{key}`.
  final String? name,

  /// Optional. Options for user acceptance testing.
  final GoogleCloudRecaptchaenterpriseV1TestingOptionsResponse? testingOptions,

  /// Optional. Settings for WAF
  final GoogleCloudRecaptchaenterpriseV1WafSettingsResponse? wafSettings,

  /// Settings for keys that can be used by websites.
  final GoogleCloudRecaptchaenterpriseV1WebKeySettingsResponse? webSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidSettings': ?androidSettings?.toMap(),
      'createTime': ?createTime,
      'displayName': ?displayName,
      'iosSettings': ?iosSettings?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'testingOptions': ?testingOptions?.toMap(),
      'wafSettings': ?wafSettings?.toMap(),
      'webSettings': ?webSettings?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidSettings: pulumi.decodeNullableObject(
        map['androidSettings'],
        GoogleCloudRecaptchaenterpriseV1AndroidKeySettingsResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      iosSettings: pulumi.decodeNullableObject(
        map['iosSettings'],
        GoogleCloudRecaptchaenterpriseV1IOSKeySettingsResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      testingOptions: pulumi.decodeNullableObject(
        map['testingOptions'],
        GoogleCloudRecaptchaenterpriseV1TestingOptionsResponse.fromMap,
      ),
      wafSettings: pulumi.decodeNullableObject(
        map['wafSettings'],
        GoogleCloudRecaptchaenterpriseV1WafSettingsResponse.fromMap,
      ),
      webSettings: pulumi.decodeNullableObject(
        map['webSettings'],
        GoogleCloudRecaptchaenterpriseV1WebKeySettingsResponse.fromMap,
      ),
    );
  }
}
