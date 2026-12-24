// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consent_state_healthcare_v1beta1.dart';
import 'google_cloud_healthcare_v1beta1_consent_policy.dart';

/// {@template pulumi_healthcare_v1beta1_consent_healthcare_v1beta1_args_doc}
/// The set of arguments for Consent.
/// {@endtemplate}
/// {@macro pulumi_healthcare_v1beta1_consent_healthcare_v1beta1_args_doc}
class const ConsentHealthcareV1beta1Args({
  /// The resource name of the Consent artifact that contains proof of the end user's consent, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/consentArtifacts/{consent_artifact_id}`.
  required final pulumi.Input<String> consentArtifact,
  required final pulumi.Input<String> consentStoreId,
  required final pulumi.Input<String> datasetId,

  /// Timestamp in UTC of when this Consent is considered expired.
  final pulumi.Input<String?>? expireTime,
  final pulumi.Input<String?>? location,

  /// Optional. User-supplied key-value pairs used to organize Consent resources. Metadata keys must: - be between 1 and 63 characters long - have a UTF-8 encoding of maximum 128 bytes - begin with a letter - consist of up to 63 characters including lowercase letters, numeric characters, underscores, and dashes Metadata values must be: - be between 1 and 63 characters long - have a UTF-8 encoding of maximum 128 bytes - consist of up to 63 characters including lowercase letters, numeric characters, underscores, and dashes No more than 64 metadata entries can be associated with a given consent.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Resource name of the Consent, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/consents/{consent_id}`. Cannot be changed after creation.
  final pulumi.Input<String?>? name,

  /// Optional. Represents a user's consent in terms of the resources that can be accessed and under what conditions.
  final pulumi.Input<List<GoogleCloudHealthcareV1beta1ConsentPolicy>?>?
  policies,
  final pulumi.Input<String?>? project,

  /// Indicates the current state of this Consent.
  required final pulumi.Input<ConsentStateHealthcareV1beta1> state,

  /// Input only. The time to live for this Consent from when it is created.
  final pulumi.Input<String?>? ttl,

  /// User's UUID provided by the client.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consentArtifact': consentArtifact,
      'consentStoreId': consentStoreId,
      'datasetId': datasetId,
      'expireTime': ?expireTime,
      'location': ?location,
      'metadata': ?metadata,
      'name': ?name,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudHealthcareV1beta1ConsentPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudHealthcareV1beta1ConsentPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'state':
          pulumi.Input.mapInputValue<ConsentStateHealthcareV1beta1, String>(
            state,
            (value) => value.wireValue,
          ),
      'ttl': ?ttl,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consentArtifact: pulumi.decodeInput(
        map['consentArtifact'],
        pulumi.decodeString,
      ),
      consentStoreId: pulumi.decodeInput(
        map['consentStoreId'],
        pulumi.decodeString,
      ),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudHealthcareV1beta1ConsentPolicy.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeEnumInput(
        map['state'],
        ConsentStateHealthcareV1beta1.fromValue,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
