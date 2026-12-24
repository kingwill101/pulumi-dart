// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_credential_response.dart';

/// Result data returned by getAuthConfig.
class const GetAuthConfigResult({
  /// Certificate id for client certificate
  final String? certificateId,

  /// The timestamp when the auth config is created.
  final String? createTime,

  /// The creator's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final String? creatorEmail,

  /// Credential type of the encrypted credential.
  final String? credentialType,

  /// Raw auth credentials.
  final GoogleCloudIntegrationsV1alphaCredentialResponse? decryptedCredential,

  /// A description of the auth config.
  final String? description,

  /// The name of the auth config.
  final String? displayName,

  /// Auth credential encrypted by Cloud KMS. Can be decrypted as Credential with proper KMS key.
  final String? encryptedCredential,

  /// User can define the time to receive notification after which the auth config becomes invalid. Support up to 30 days. Support granularity in hours.
  final List<String>? expiryNotificationDuration,

  /// The last modifier's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final String? lastModifierEmail,

  /// Resource name of the SFDC instance projects/{project}/locations/{location}/authConfigs/{authConfig}.
  final String? name,

  /// User provided expiry time to override. For the example of Salesforce, username/password credentials can be valid for 6 months depending on the instance settings.
  final String? overrideValidTime,

  /// The reason / details of the current status.
  final String? reason,

  /// The status of the auth config.
  final String? state,

  /// The timestamp when the auth config is modified.
  final String? updateTime,

  /// The time until the auth config is valid. Empty or max value is considered the auth config won't expire.
  final String? validTime,

  /// The visibility of the auth config.
  final String? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': ?certificateId,
      'createTime': ?createTime,
      'creatorEmail': ?creatorEmail,
      'credentialType': ?credentialType,
      'decryptedCredential': ?decryptedCredential?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'encryptedCredential': ?encryptedCredential,
      'expiryNotificationDuration': ?expiryNotificationDuration,
      'lastModifierEmail': ?lastModifierEmail,
      'name': ?name,
      'overrideValidTime': ?overrideValidTime,
      'reason': ?reason,
      'state': ?state,
      'updateTime': ?updateTime,
      'validTime': ?validTime,
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptional(
        map['certificateId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creatorEmail: pulumi.decodeOptional(
        map['creatorEmail'],
        pulumi.decodeString,
      ),
      credentialType: pulumi.decodeOptional(
        map['credentialType'],
        pulumi.decodeString,
      ),
      decryptedCredential: pulumi.decodeNullableObject(
        map['decryptedCredential'],
        GoogleCloudIntegrationsV1alphaCredentialResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptional(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      expiryNotificationDuration: pulumi.decodeOptional(
        map['expiryNotificationDuration'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastModifierEmail: pulumi.decodeOptional(
        map['lastModifierEmail'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      overrideValidTime: pulumi.decodeOptional(
        map['overrideValidTime'],
        pulumi.decodeString,
      ),
      reason: pulumi.decodeOptional(map['reason'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      validTime: pulumi.decodeOptional(map['validTime'], pulumi.decodeString),
      visibility: pulumi.decodeOptional(map['visibility'], pulumi.decodeString),
    );
  }
}
