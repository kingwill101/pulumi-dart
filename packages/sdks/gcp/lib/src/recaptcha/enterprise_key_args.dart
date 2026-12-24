// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_key_android_settings.dart';
import 'enterprise_key_ios_settings.dart';
import 'enterprise_key_testing_options.dart';
import 'enterprise_key_waf_settings.dart';
import 'enterprise_key_web_settings.dart';

/// {@template pulumi_recaptcha_enterprise_key_enterprise_key_args_doc}
/// The set of arguments for EnterpriseKey.
/// {@endtemplate}
/// {@macro pulumi_recaptcha_enterprise_key_enterprise_key_args_doc}
class const EnterpriseKeyArgs({
  /// Settings for keys that can be used by Android apps.
  final pulumi.Input<EnterpriseKeyAndroidSettings?>? androidSettings,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Human-readable display name of this key. Modifiable by user.
  ///
  ///
  ///
  /// - - -
  required final pulumi.Input<String> displayName,

  /// Settings for keys that can be used by reCAPTCHA Express.
  final pulumi.Input<Map<String, dynamic>?>? expressSettings,

  /// Settings for keys that can be used by iOS apps.
  final pulumi.Input<EnterpriseKeyIosSettings?>? iosSettings,

  /// See [Creating and managing labels](https://cloud.google.com/recaptcha-enterprise/docs/labels).
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The project for the resource
  final pulumi.Input<String?>? project,

  /// Options for user acceptance testing.
  final pulumi.Input<EnterpriseKeyTestingOptions?>? testingOptions,

  /// Settings for keys that can be used by universal frontend integrations.
  final pulumi.Input<Map<String, dynamic>?>? universalSettings,

  /// Settings specific to keys that can be used for WAF (Web Application Firewall).
  final pulumi.Input<EnterpriseKeyWafSettings?>? wafSettings,

  /// Settings for keys that can be used by websites.
  final pulumi.Input<EnterpriseKeyWebSettings?>? webSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseKeyAndroidSettings,
            Map<String, dynamic>
          >(androidSettings, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'expressSettings': ?expressSettings,
      'iosSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseKeyIosSettings,
            Map<String, dynamic>
          >(iosSettings, (value) => value.toMap()),
      'labels': ?labels,
      'project': ?project,
      'testingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseKeyTestingOptions,
            Map<String, dynamic>
          >(testingOptions, (value) => value.toMap()),
      'universalSettings': ?universalSettings,
      'wafSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseKeyWafSettings,
            Map<String, dynamic>
          >(wafSettings, (value) => value.toMap()),
      'webSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseKeyWebSettings,
            Map<String, dynamic>
          >(webSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidSettings: pulumi.decodeOptionalObjectInput(
        map['androidSettings'],
        EnterpriseKeyAndroidSettings.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      expressSettings: pulumi.decodeOptionalInput(
        map['expressSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      iosSettings: pulumi.decodeOptionalObjectInput(
        map['iosSettings'],
        EnterpriseKeyIosSettings.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      testingOptions: pulumi.decodeOptionalObjectInput(
        map['testingOptions'],
        EnterpriseKeyTestingOptions.fromMap,
      ),
      universalSettings: pulumi.decodeOptionalInput(
        map['universalSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      wafSettings: pulumi.decodeOptionalObjectInput(
        map['wafSettings'],
        EnterpriseKeyWafSettings.fromMap,
      ),
      webSettings: pulumi.decodeOptionalObjectInput(
        map['webSettings'],
        EnterpriseKeyWebSettings.fromMap,
      ),
    );
  }
}
