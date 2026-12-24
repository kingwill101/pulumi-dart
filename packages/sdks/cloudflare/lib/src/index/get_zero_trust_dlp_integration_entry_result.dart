// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_integration_entry_confidence.dart';
import 'get_zero_trust_dlp_integration_entry_pattern.dart';
import 'get_zero_trust_dlp_integration_entry_profile.dart';
import 'get_zero_trust_dlp_integration_entry_variant.dart';

/// Result data returned by getZeroTrustDlpIntegrationEntry.
class const GetZeroTrustDlpIntegrationEntryResult({
  final String? accountId,

  /// For `type: exactData`: Only applies to custom word lists.
  /// Determines if the words should be matched in a case-sensitive manner
  /// Cannot be set to false if secret is true
  final bool? caseSensitive,
  final GetZeroTrustDlpIntegrationEntryConfidence? confidence,
  final String? createdAt,

  /// For `type: predefined`: Whether this entry is deprecated for new use. This is computed from the static catalog and
  /// emitted only when true.
  final bool? deprecated,

  /// For `type: customPromptTopic`: The optional description of the custom prompt topic entry.
  final String? description,
  final bool? enabled,
  final String? entryId,
  final String? id,
  final String? name,
  final GetZeroTrustDlpIntegrationEntryPattern? pattern,
  final String? profileId,
  final List<GetZeroTrustDlpIntegrationEntryProfile>? profiles,
  final bool? secret,
  final String? type,
  final String? updatedAt,
  final String? uploadStatus,
  final List<String>? validatorIds,
  final GetZeroTrustDlpIntegrationEntryVariant? variant,
  final List<String>? wordLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'caseSensitive': ?caseSensitive,
      'confidence': ?confidence?.toMap(),
      'createdAt': ?createdAt,
      'deprecated': ?deprecated,
      'description': ?description,
      'enabled': ?enabled,
      'entryId': ?entryId,
      'id': ?id,
      'name': ?name,
      'pattern': ?pattern?.toMap(),
      'profileId': ?profileId,
      'profiles': ?switch (profiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpIntegrationEntryProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'secret': ?secret,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'uploadStatus': ?uploadStatus,
      'validatorIds': ?validatorIds,
      'variant': ?variant?.toMap(),
      'wordLists': ?wordLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      caseSensitive: pulumi.decodeOptional(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      confidence: pulumi.decodeNullableObject(
        map['confidence'],
        GetZeroTrustDlpIntegrationEntryConfidence.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deprecated: pulumi.decodeOptional(map['deprecated'], pulumi.decodeBool),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      entryId: pulumi.decodeOptional(map['entryId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pattern: pulumi.decodeNullableObject(
        map['pattern'],
        GetZeroTrustDlpIntegrationEntryPattern.fromMap,
      ),
      profileId: pulumi.decodeOptional(map['profileId'], pulumi.decodeString),
      profiles: pulumi.decodeOptional(
        map['profiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpIntegrationEntryProfile.fromMap,
        ),
      ),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeBool),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      uploadStatus: pulumi.decodeOptional(
        map['uploadStatus'],
        pulumi.decodeString,
      ),
      validatorIds: pulumi.decodeOptional(
        map['validatorIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      variant: pulumi.decodeNullableObject(
        map['variant'],
        GetZeroTrustDlpIntegrationEntryVariant.fromMap,
      ),
      wordLists: pulumi.decodeOptional(
        map['wordLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
