// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_client_permission_config_response.dart';
import 'google_cloud_identitytoolkit_admin_v2_email_privacy_config_response.dart';
import 'google_cloud_identitytoolkit_admin_v2_hash_config_response.dart';
import 'google_cloud_identitytoolkit_admin_v2_inheritance_response.dart';
import 'google_cloud_identitytoolkit_admin_v2_monitoring_config_response.dart';
import 'google_cloud_identitytoolkit_admin_v2_multi_factor_auth_config_response.dart';
import 'google_cloud_identitytoolkit_admin_v2_password_policy_config_response.dart';
import 'google_cloud_identitytoolkit_admin_v2_recaptcha_config_response.dart';
import 'google_cloud_identitytoolkit_admin_v2_sms_region_config_response.dart';

/// Result data returned by getTenant.
class const GetTenantResult({
  /// Whether to allow email/password user authentication.
  final bool? allowPasswordSignup,

  /// Whether anonymous users will be auto-deleted after a period of 30 days.
  final bool? autodeleteAnonymousUsers,

  /// Options related to how clients making requests on behalf of a project should be configured.
  final GoogleCloudIdentitytoolkitAdminV2ClientPermissionConfigResponse? client,

  /// Whether authentication is disabled for the tenant. If true, the users under the disabled tenant are not allowed to sign-in. Admins of the disabled tenant are not able to manage its users.
  final bool? disableAuth,

  /// Display name of the tenant.
  final String? displayName,

  /// Configuration for settings related to email privacy and public visibility.
  final GoogleCloudIdentitytoolkitAdminV2EmailPrivacyConfigResponse?
  emailPrivacyConfig,

  /// Whether to enable anonymous user authentication.
  final bool? enableAnonymousUser,

  /// Whether to enable email link user authentication.
  final bool? enableEmailLinkSignin,

  /// Hash config information of a tenant for display on Pantheon. This can only be displayed on Pantheon to avoid the sensitive information to get accidentally leaked. Only returned in GetTenant response to restrict reading of this information. Requires firebaseauth.configs.getHashConfig permission on the agent project for returning this field.
  final GoogleCloudIdentitytoolkitAdminV2HashConfigResponse? hashConfig,

  /// Specify the settings that the tenant could inherit.
  final GoogleCloudIdentitytoolkitAdminV2InheritanceResponse? inheritance,

  /// The tenant-level configuration of MFA options.
  final GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfigResponse?
  mfaConfig,

  /// Configuration related to monitoring project activity.
  final GoogleCloudIdentitytoolkitAdminV2MonitoringConfigResponse? monitoring,

  /// Resource name of a tenant. For example: "projects/{project-id}/tenants/{tenant-id}"
  final String? name,

  /// The tenant-level password policy config
  final GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfigResponse?
  passwordPolicyConfig,

  /// The tenant-level reCAPTCHA config.
  final GoogleCloudIdentitytoolkitAdminV2RecaptchaConfigResponse?
  recaptchaConfig,

  /// Configures which regions are enabled for SMS verification code sending.
  final GoogleCloudIdentitytoolkitAdminV2SmsRegionConfigResponse?
  smsRegionConfig,

  /// A map of pairs that can be used for MFA. The phone number should be in E.164 format (https://www.itu.int/rec/T-REC-E.164/) and a maximum of 10 pairs can be added (error will be thrown once exceeded).
  final Map<String, String>? testPhoneNumbers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPasswordSignup': ?allowPasswordSignup,
      'autodeleteAnonymousUsers': ?autodeleteAnonymousUsers,
      'client': ?client?.toMap(),
      'disableAuth': ?disableAuth,
      'displayName': ?displayName,
      'emailPrivacyConfig': ?emailPrivacyConfig?.toMap(),
      'enableAnonymousUser': ?enableAnonymousUser,
      'enableEmailLinkSignin': ?enableEmailLinkSignin,
      'hashConfig': ?hashConfig?.toMap(),
      'inheritance': ?inheritance?.toMap(),
      'mfaConfig': ?mfaConfig?.toMap(),
      'monitoring': ?monitoring?.toMap(),
      'name': ?name,
      'passwordPolicyConfig': ?passwordPolicyConfig?.toMap(),
      'recaptchaConfig': ?recaptchaConfig?.toMap(),
      'smsRegionConfig': ?smsRegionConfig?.toMap(),
      'testPhoneNumbers': ?testPhoneNumbers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPasswordSignup: pulumi.decodeOptional(
        map['allowPasswordSignup'],
        pulumi.decodeBool,
      ),
      autodeleteAnonymousUsers: pulumi.decodeOptional(
        map['autodeleteAnonymousUsers'],
        pulumi.decodeBool,
      ),
      client: pulumi.decodeNullableObject(
        map['client'],
        GoogleCloudIdentitytoolkitAdminV2ClientPermissionConfigResponse.fromMap,
      ),
      disableAuth: pulumi.decodeOptional(map['disableAuth'], pulumi.decodeBool),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      emailPrivacyConfig: pulumi.decodeNullableObject(
        map['emailPrivacyConfig'],
        GoogleCloudIdentitytoolkitAdminV2EmailPrivacyConfigResponse.fromMap,
      ),
      enableAnonymousUser: pulumi.decodeOptional(
        map['enableAnonymousUser'],
        pulumi.decodeBool,
      ),
      enableEmailLinkSignin: pulumi.decodeOptional(
        map['enableEmailLinkSignin'],
        pulumi.decodeBool,
      ),
      hashConfig: pulumi.decodeNullableObject(
        map['hashConfig'],
        GoogleCloudIdentitytoolkitAdminV2HashConfigResponse.fromMap,
      ),
      inheritance: pulumi.decodeNullableObject(
        map['inheritance'],
        GoogleCloudIdentitytoolkitAdminV2InheritanceResponse.fromMap,
      ),
      mfaConfig: pulumi.decodeNullableObject(
        map['mfaConfig'],
        GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfigResponse.fromMap,
      ),
      monitoring: pulumi.decodeNullableObject(
        map['monitoring'],
        GoogleCloudIdentitytoolkitAdminV2MonitoringConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      passwordPolicyConfig: pulumi.decodeNullableObject(
        map['passwordPolicyConfig'],
        GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfigResponse.fromMap,
      ),
      recaptchaConfig: pulumi.decodeNullableObject(
        map['recaptchaConfig'],
        GoogleCloudIdentitytoolkitAdminV2RecaptchaConfigResponse.fromMap,
      ),
      smsRegionConfig: pulumi.decodeNullableObject(
        map['smsRegionConfig'],
        GoogleCloudIdentitytoolkitAdminV2SmsRegionConfigResponse.fromMap,
      ),
      testPhoneNumbers: pulumi.decodeOptional(
        map['testPhoneNumbers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
