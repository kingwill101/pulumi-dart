// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_client_permission_config.dart';
import 'google_cloud_identitytoolkit_admin_v2_email_privacy_config.dart';
import 'google_cloud_identitytoolkit_admin_v2_inheritance.dart';
import 'google_cloud_identitytoolkit_admin_v2_monitoring_config.dart';
import 'google_cloud_identitytoolkit_admin_v2_multi_factor_auth_config.dart';
import 'google_cloud_identitytoolkit_admin_v2_password_policy_config.dart';
import 'google_cloud_identitytoolkit_admin_v2_recaptcha_config.dart';
import 'google_cloud_identitytoolkit_admin_v2_sms_region_config.dart';

/// {@template pulumi_identitytoolkit_v2_tenant_args_doc}
/// The set of arguments for Tenant.
/// {@endtemplate}
/// {@macro pulumi_identitytoolkit_v2_tenant_args_doc}
class const TenantArgs({
  /// Whether to allow email/password user authentication.
  final pulumi.Input<bool?>? allowPasswordSignup,

  /// Whether anonymous users will be auto-deleted after a period of 30 days.
  final pulumi.Input<bool?>? autodeleteAnonymousUsers,

  /// Options related to how clients making requests on behalf of a project should be configured.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2ClientPermissionConfig?>?
  client,

  /// Whether authentication is disabled for the tenant. If true, the users under the disabled tenant are not allowed to sign-in. Admins of the disabled tenant are not able to manage its users.
  final pulumi.Input<bool?>? disableAuth,

  /// Display name of the tenant.
  final pulumi.Input<String?>? displayName,

  /// Configuration for settings related to email privacy and public visibility.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2EmailPrivacyConfig?>?
  emailPrivacyConfig,

  /// Whether to enable anonymous user authentication.
  final pulumi.Input<bool?>? enableAnonymousUser,

  /// Whether to enable email link user authentication.
  final pulumi.Input<bool?>? enableEmailLinkSignin,

  /// Specify the settings that the tenant could inherit.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2Inheritance?>?
  inheritance,

  /// The tenant-level configuration of MFA options.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfig?>?
  mfaConfig,

  /// Configuration related to monitoring project activity.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2MonitoringConfig?>?
  monitoring,

  /// The tenant-level password policy config
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfig?>?
  passwordPolicyConfig,
  final pulumi.Input<String?>? project,

  /// The tenant-level reCAPTCHA config.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2RecaptchaConfig?>?
  recaptchaConfig,

  /// Configures which regions are enabled for SMS verification code sending.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2SmsRegionConfig?>?
  smsRegionConfig,

  /// A map of pairs that can be used for MFA. The phone number should be in E.164 format (https://www.itu.int/rec/T-REC-E.164/) and a maximum of 10 pairs can be added (error will be thrown once exceeded).
  final pulumi.Input<Map<String, String>?>? testPhoneNumbers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPasswordSignup': ?allowPasswordSignup,
      'autodeleteAnonymousUsers': ?autodeleteAnonymousUsers,
      'client':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2ClientPermissionConfig,
            Map<String, dynamic>
          >(client, (value) => value.toMap()),
      'disableAuth': ?disableAuth,
      'displayName': ?displayName,
      'emailPrivacyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2EmailPrivacyConfig,
            Map<String, dynamic>
          >(emailPrivacyConfig, (value) => value.toMap()),
      'enableAnonymousUser': ?enableAnonymousUser,
      'enableEmailLinkSignin': ?enableEmailLinkSignin,
      'inheritance':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2Inheritance,
            Map<String, dynamic>
          >(inheritance, (value) => value.toMap()),
      'mfaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfig,
            Map<String, dynamic>
          >(mfaConfig, (value) => value.toMap()),
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2MonitoringConfig,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'passwordPolicyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfig,
            Map<String, dynamic>
          >(passwordPolicyConfig, (value) => value.toMap()),
      'project': ?project,
      'recaptchaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2RecaptchaConfig,
            Map<String, dynamic>
          >(recaptchaConfig, (value) => value.toMap()),
      'smsRegionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2SmsRegionConfig,
            Map<String, dynamic>
          >(smsRegionConfig, (value) => value.toMap()),
      'testPhoneNumbers': ?testPhoneNumbers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPasswordSignup: pulumi.decodeOptionalInput(
        map['allowPasswordSignup'],
        pulumi.decodeBool,
      ),
      autodeleteAnonymousUsers: pulumi.decodeOptionalInput(
        map['autodeleteAnonymousUsers'],
        pulumi.decodeBool,
      ),
      client: pulumi.decodeOptionalObjectInput(
        map['client'],
        GoogleCloudIdentitytoolkitAdminV2ClientPermissionConfig.fromMap,
      ),
      disableAuth: pulumi.decodeOptionalInput(
        map['disableAuth'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      emailPrivacyConfig: pulumi.decodeOptionalObjectInput(
        map['emailPrivacyConfig'],
        GoogleCloudIdentitytoolkitAdminV2EmailPrivacyConfig.fromMap,
      ),
      enableAnonymousUser: pulumi.decodeOptionalInput(
        map['enableAnonymousUser'],
        pulumi.decodeBool,
      ),
      enableEmailLinkSignin: pulumi.decodeOptionalInput(
        map['enableEmailLinkSignin'],
        pulumi.decodeBool,
      ),
      inheritance: pulumi.decodeOptionalObjectInput(
        map['inheritance'],
        GoogleCloudIdentitytoolkitAdminV2Inheritance.fromMap,
      ),
      mfaConfig: pulumi.decodeOptionalObjectInput(
        map['mfaConfig'],
        GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfig.fromMap,
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        GoogleCloudIdentitytoolkitAdminV2MonitoringConfig.fromMap,
      ),
      passwordPolicyConfig: pulumi.decodeOptionalObjectInput(
        map['passwordPolicyConfig'],
        GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      recaptchaConfig: pulumi.decodeOptionalObjectInput(
        map['recaptchaConfig'],
        GoogleCloudIdentitytoolkitAdminV2RecaptchaConfig.fromMap,
      ),
      smsRegionConfig: pulumi.decodeOptionalObjectInput(
        map['smsRegionConfig'],
        GoogleCloudIdentitytoolkitAdminV2SmsRegionConfig.fromMap,
      ),
      testPhoneNumbers: pulumi.decodeOptionalInput(
        map['testPhoneNumbers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
