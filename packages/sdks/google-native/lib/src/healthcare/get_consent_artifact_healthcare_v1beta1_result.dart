// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_response_healthcare_v1beta1.dart';
import 'signature_response_healthcare_v1beta1.dart';

/// Result data returned by getConsentArtifact.
class const GetConsentArtifactHealthcareV1beta1Result({
  /// Optional. Screenshots, PDFs, or other binary information documenting the user's consent.
  final List<ImageResponseHealthcareV1beta1>? consentContentScreenshots,

  /// Optional. An string indicating the version of the consent information shown to the user.
  final String? consentContentVersion,

  /// Optional. A signature from a guardian.
  final SignatureResponseHealthcareV1beta1? guardianSignature,

  /// Optional. Metadata associated with the Consent artifact. For example, the consent locale or user agent version.
  final Map<String, String>? metadata,

  /// Resource name of the Consent artifact, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/consentArtifacts/{consent_artifact_id}`. Cannot be changed after creation.
  final String? name,

  /// User's UUID provided by the client.
  final String? userId,

  /// Optional. User's signature.
  final SignatureResponseHealthcareV1beta1? userSignature,

  /// Optional. A signature from a witness.
  final SignatureResponseHealthcareV1beta1? witnessSignature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consentContentScreenshots': ?switch (consentContentScreenshots) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ImageResponseHealthcareV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'consentContentVersion': ?consentContentVersion,
      'guardianSignature': ?guardianSignature?.toMap(),
      'metadata': ?metadata,
      'name': ?name,
      'userId': ?userId,
      'userSignature': ?userSignature?.toMap(),
      'witnessSignature': ?witnessSignature?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consentContentScreenshots: pulumi.decodeOptional(
        map['consentContentScreenshots'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageResponseHealthcareV1beta1.fromMap,
        ),
      ),
      consentContentVersion: pulumi.decodeOptional(
        map['consentContentVersion'],
        pulumi.decodeString,
      ),
      guardianSignature: pulumi.decodeNullableObject(
        map['guardianSignature'],
        SignatureResponseHealthcareV1beta1.fromMap,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
      userSignature: pulumi.decodeNullableObject(
        map['userSignature'],
        SignatureResponseHealthcareV1beta1.fromMap,
      ),
      witnessSignature: pulumi.decodeNullableObject(
        map['witnessSignature'],
        SignatureResponseHealthcareV1beta1.fromMap,
      ),
    );
  }
}
