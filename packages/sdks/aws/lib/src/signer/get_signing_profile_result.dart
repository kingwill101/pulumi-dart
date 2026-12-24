// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_signing_profile_revocation_record.dart';
import 'get_signing_profile_signature_validity_period.dart';
import 'get_signing_profile_signing_material.dart';

/// Result data returned by getSigningProfile.
class const GetSigningProfileResult({
  /// ARN for the signing profile.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// A human-readable name for the signing platform associated with the signing profile.
  final String? platformDisplayName,

  /// ID of the platform that is used by the target signing profile.
  final String? platformId,
  final String? region,

  /// Revocation information for a signing profile.
  final List<GetSigningProfileRevocationRecord>? revocationRecords,

  /// The validity period for a signing job.
  final List<GetSigningProfileSignatureValidityPeriod>?
  signatureValidityPeriods,

  /// AWS Certificate Manager certificate that will be used to sign code with the new signing profile.
  final List<GetSigningProfileSigningMaterial>? signingMaterials,

  /// Map of key-value pairs for signing.
  final Map<String, String>? signingParameters,

  /// Status of the target signing profile.
  final String? status,

  /// List of tags associated with the signing profile.
  final Map<String, String>? tags,

  /// Current version of the signing profile.
  final String? version,

  /// Signing profile ARN, including the profile version.
  final String? versionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'name': ?name,
      'platformDisplayName': ?platformDisplayName,
      'platformId': ?platformId,
      'region': ?region,
      'revocationRecords': ?switch (revocationRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSigningProfileRevocationRecord,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'signatureValidityPeriods': ?switch (signatureValidityPeriods) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSigningProfileSignatureValidityPeriod,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'signingMaterials': ?switch (signingMaterials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSigningProfileSigningMaterial,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'signingParameters': ?signingParameters,
      'status': ?status,
      'tags': ?tags,
      'version': ?version,
      'versionArn': ?versionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platformDisplayName: pulumi.decodeOptional(
        map['platformDisplayName'],
        pulumi.decodeString,
      ),
      platformId: pulumi.decodeOptional(map['platformId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      revocationRecords: pulumi.decodeOptional(
        map['revocationRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSigningProfileRevocationRecord.fromMap,
        ),
      ),
      signatureValidityPeriods: pulumi.decodeOptional(
        map['signatureValidityPeriods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSigningProfileSignatureValidityPeriod.fromMap,
        ),
      ),
      signingMaterials: pulumi.decodeOptional(
        map['signingMaterials'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSigningProfileSigningMaterial.fromMap,
        ),
      ),
      signingParameters: pulumi.decodeOptional(
        map['signingParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      versionArn: pulumi.decodeOptional(map['versionArn'], pulumi.decodeString),
    );
  }
}
