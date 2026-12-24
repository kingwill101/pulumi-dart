// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_response.dart';
import 'signature_response.dart';

/// Result data returned by getConsentArtifact.
class const GetConsentArtifactResult({
  /// Optional. Screenshots, PDFs, or other binary information documenting the user's consent.
  final List<ImageResponse>? consentContentScreenshots,

  /// Optional. An string indicating the version of the consent information shown to the user.
  final String? consentContentVersion,

  /// Optional. A signature from a guardian.
  final SignatureResponse? guardianSignature,

  /// Optional. Metadata associated with the Consent artifact. For example, the consent locale or user agent version.
  final Map<String, String>? metadata,

  /// Resource name of the Consent artifact, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/consentArtifacts/{consent_artifact_id}`. Cannot be changed after creation.
  final String? name,

  /// User's UUID provided by the client.
  final String? userId,

  /// Optional. User's signature.
  final SignatureResponse? userSignature,

  /// Optional. A signature from a witness.
  final SignatureResponse? witnessSignature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consentContentScreenshots': ?switch (consentContentScreenshots) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ImageResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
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
        (value) => pulumi.decodeObjectList(value, ImageResponse.fromMap),
      ),
      consentContentVersion: pulumi.decodeOptional(
        map['consentContentVersion'],
        pulumi.decodeString,
      ),
      guardianSignature: pulumi.decodeNullableObject(
        map['guardianSignature'],
        SignatureResponse.fromMap,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
      userSignature: pulumi.decodeNullableObject(
        map['userSignature'],
        SignatureResponse.fromMap,
      ),
      witnessSignature: pulumi.decodeNullableObject(
        map['witnessSignature'],
        SignatureResponse.fromMap,
      ),
    );
  }
}
