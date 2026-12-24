// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_healthcare_v1beta1_consent_policy_response.dart';

/// Result data returned by getConsent.
class const GetConsentHealthcareV1beta1Result({
  /// The resource name of the Consent artifact that contains proof of the end user's consent, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/consentArtifacts/{consent_artifact_id}`.
  final String? consentArtifact,

  /// Timestamp in UTC of when this Consent is considered expired.
  final String? expireTime,

  /// Optional. User-supplied key-value pairs used to organize Consent resources. Metadata keys must: - be between 1 and 63 characters long - have a UTF-8 encoding of maximum 128 bytes - begin with a letter - consist of up to 63 characters including lowercase letters, numeric characters, underscores, and dashes Metadata values must be: - be between 1 and 63 characters long - have a UTF-8 encoding of maximum 128 bytes - consist of up to 63 characters including lowercase letters, numeric characters, underscores, and dashes No more than 64 metadata entries can be associated with a given consent.
  final Map<String, String>? metadata,

  /// Resource name of the Consent, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/consents/{consent_id}`. Cannot be changed after creation.
  final String? name,

  /// Optional. Represents a user's consent in terms of the resources that can be accessed and under what conditions.
  final List<GoogleCloudHealthcareV1beta1ConsentPolicyResponse>? policies,

  /// The timestamp that the revision was created.
  final String? revisionCreateTime,

  /// The revision ID of the Consent. The format is an 8-character hexadecimal string. Refer to a specific revision of a Consent by appending `@{revision_id}` to the Consent's resource name.
  final String? revisionId,

  /// Indicates the current state of this Consent.
  final String? state,

  /// Input only. The time to live for this Consent from when it is created.
  final String? ttl,

  /// User's UUID provided by the client.
  final String? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consentArtifact': ?consentArtifact,
      'expireTime': ?expireTime,
      'metadata': ?metadata,
      'name': ?name,
      'policies': ?switch (policies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudHealthcareV1beta1ConsentPolicyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'revisionCreateTime': ?revisionCreateTime,
      'revisionId': ?revisionId,
      'state': ?state,
      'ttl': ?ttl,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consentArtifact: pulumi.decodeOptional(
        map['consentArtifact'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudHealthcareV1beta1ConsentPolicyResponse.fromMap,
        ),
      ),
      revisionCreateTime: pulumi.decodeOptional(
        map['revisionCreateTime'],
        pulumi.decodeString,
      ),
      revisionId: pulumi.decodeOptional(map['revisionId'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
    );
  }
}
