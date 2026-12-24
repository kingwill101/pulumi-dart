// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_pool_account_recovery_setting.dart';
import 'get_user_pool_admin_create_user_config.dart';
import 'get_user_pool_device_configuration.dart';
import 'get_user_pool_email_configuration.dart';
import 'get_user_pool_lambda_config.dart';
import 'get_user_pool_schema_attribute.dart';
import 'get_user_pool_user_pool_add_on.dart';

/// Result data returned by getUserPool.
class const GetUserPoolResult({
  final List<GetUserPoolAccountRecoverySetting>? accountRecoverySettings,
  final List<GetUserPoolAdminCreateUserConfig>? adminCreateUserConfigs,

  /// ARN of the User Pool.
  /// * accountRecoverySetting - The available verified method a user can use to recover their password when they call ForgotPassword. You can use this setting to define a preferred method when a user has more than one method available. With this setting, SMS doesn't qualify for a valid password recovery mechanism if the user also has SMS multi-factor authentication (MFA) activated. In the absence of this setting, Amazon Cognito uses the legacy behavior to determine the recovery method where SMS is preferred through email.
  /// * adminCreateUserConfig - The configuration for AdminCreateUser requests.
  final String? arn,

  /// The attributes that are auto-verified in a user pool.
  final List<String>? autoVerifiedAttributes,

  /// The date and time, in ISO 8601 format, when the item was created.
  final String? creationDate,

  /// A custom domain name that you provide to Amazon Cognito. This parameter applies only if you use a custom domain to host the sign-up and sign-in pages for your application. An example of a custom domain name might be auth.example.com.
  final String? customDomain,

  /// When active, DeletionProtection prevents accidental deletion of your user pool. Before you can delete a user pool that you have protected against deletion, you must deactivate this feature.
  /// * deviceConfiguration - The device-remembering configuration for a user pool. A null value indicates that you have deactivated device remembering in your user pool.
  final String? deletionProtection,
  final List<GetUserPoolDeviceConfiguration>? deviceConfigurations,

  /// The domain prefix, if the user pool has a domain associated with it.
  /// * emailConfiguration - The email configuration of your user pool. The email configuration type sets your preferred sending method, AWS Region, and sender for messages from your user pool.
  final String? domain,
  final List<GetUserPoolEmailConfiguration>? emailConfigurations,

  /// A number estimating the size of the user pool.
  /// * lambdaConfig - The AWS Lambda triggers associated with the user pool.
  final int? estimatedNumberOfUsers,
  final String? id,
  final List<GetUserPoolLambdaConfig>? lambdaConfigs,

  /// The date and time, in ISO 8601 format, when the item was modified.
  final String? lastModifiedDate,

  /// Can be one of the following values: `OFF` | `ON` | `OPTIONAL`
  final String? mfaConfiguration,

  /// - Name of the attribute.
  final String? name,
  final String? region,
  final List<GetUserPoolSchemaAttribute>? schemaAttributes,

  /// The contents of the SMS authentication message.
  final String? smsAuthenticationMessage,

  /// The reason why the SMS configuration can't send the messages to your users.
  final String? smsConfigurationFailure,

  /// The contents of the SMS authentication message.
  final String? smsVerificationMessage,

  /// Map of tags assigned to the resource.
  /// * userPoolAddOns - The user pool add-ons configuration.
  final Map<String, String>? tags,
  final List<GetUserPoolUserPoolAddOn>? userPoolAddOns,
  final String? userPoolId,

  /// (Deprecated) Map of tags assigned to the resource.
  final Map<String, String>? userPoolTags,

  /// Specifies whether a user can use an email address or phone number as a username when they sign up.
  final List<String>? usernameAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountRecoverySettings': ?switch (accountRecoverySettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserPoolAccountRecoverySetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'adminCreateUserConfigs': ?switch (adminCreateUserConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserPoolAdminCreateUserConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'arn': ?arn,
      'autoVerifiedAttributes': ?autoVerifiedAttributes,
      'creationDate': ?creationDate,
      'customDomain': ?customDomain,
      'deletionProtection': ?deletionProtection,
      'deviceConfigurations': ?switch (deviceConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserPoolDeviceConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'domain': ?domain,
      'emailConfigurations': ?switch (emailConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserPoolEmailConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'estimatedNumberOfUsers': ?estimatedNumberOfUsers,
      'id': ?id,
      'lambdaConfigs': ?switch (lambdaConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserPoolLambdaConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'lastModifiedDate': ?lastModifiedDate,
      'mfaConfiguration': ?mfaConfiguration,
      'name': ?name,
      'region': ?region,
      'schemaAttributes': ?switch (schemaAttributes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserPoolSchemaAttribute,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'smsAuthenticationMessage': ?smsAuthenticationMessage,
      'smsConfigurationFailure': ?smsConfigurationFailure,
      'smsVerificationMessage': ?smsVerificationMessage,
      'tags': ?tags,
      'userPoolAddOns': ?switch (userPoolAddOns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserPoolUserPoolAddOn,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'userPoolId': ?userPoolId,
      'userPoolTags': ?userPoolTags,
      'usernameAttributes': ?usernameAttributes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountRecoverySettings: pulumi.decodeOptional(
        map['accountRecoverySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolAccountRecoverySetting.fromMap,
        ),
      ),
      adminCreateUserConfigs: pulumi.decodeOptional(
        map['adminCreateUserConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolAdminCreateUserConfig.fromMap,
        ),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      autoVerifiedAttributes: pulumi.decodeOptional(
        map['autoVerifiedAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      customDomain: pulumi.decodeOptional(
        map['customDomain'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeString,
      ),
      deviceConfigurations: pulumi.decodeOptional(
        map['deviceConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolDeviceConfiguration.fromMap,
        ),
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      emailConfigurations: pulumi.decodeOptional(
        map['emailConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolEmailConfiguration.fromMap,
        ),
      ),
      estimatedNumberOfUsers: pulumi.decodeOptional(
        map['estimatedNumberOfUsers'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lambdaConfigs: pulumi.decodeOptional(
        map['lambdaConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetUserPoolLambdaConfig.fromMap),
      ),
      lastModifiedDate: pulumi.decodeOptional(
        map['lastModifiedDate'],
        pulumi.decodeString,
      ),
      mfaConfiguration: pulumi.decodeOptional(
        map['mfaConfiguration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      schemaAttributes: pulumi.decodeOptional(
        map['schemaAttributes'],
        (value) =>
            pulumi.decodeObjectList(value, GetUserPoolSchemaAttribute.fromMap),
      ),
      smsAuthenticationMessage: pulumi.decodeOptional(
        map['smsAuthenticationMessage'],
        pulumi.decodeString,
      ),
      smsConfigurationFailure: pulumi.decodeOptional(
        map['smsConfigurationFailure'],
        pulumi.decodeString,
      ),
      smsVerificationMessage: pulumi.decodeOptional(
        map['smsVerificationMessage'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userPoolAddOns: pulumi.decodeOptional(
        map['userPoolAddOns'],
        (value) =>
            pulumi.decodeObjectList(value, GetUserPoolUserPoolAddOn.fromMap),
      ),
      userPoolId: pulumi.decodeOptional(map['userPoolId'], pulumi.decodeString),
      userPoolTags: pulumi.decodeOptional(
        map['userPoolTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      usernameAttributes: pulumi.decodeOptional(
        map['usernameAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
